#include "veyra/ui/UpdateChecker.h"
#include <QCoreApplication>
#include <QDesktopServices>
#include <QDir>
#include <QFileInfo>
#include <QJsonArray>
#include <QJsonDocument>
#include <QJsonObject>
#include <QNetworkRequest>
#include <QProcess>
#include <QRegularExpression>
#include <QStandardPaths>
#include <QVersionNumber>
#include <QDebug>
#include <algorithm>
#ifdef _WIN32
#ifndef NOMINMAX
#define NOMINMAX
#endif
#include <windows.h>
#include <shellapi.h>
#endif

namespace veyra::ui {
namespace {
constexpr qsizetype maxBody = 128 * 1024;
constexpr qsizetype maxChecksumsBody = 64 * 1024;

QVersionNumber versionNumber(const QString& text, bool local) {
    static const QRegularExpression stable(QStringLiteral("^v?([0-9]+\\.[0-9]+\\.[0-9]+(?:\\.[0-9]+)?)(?:-mod)?$"));
    static const QRegularExpression installed(QStringLiteral("^v?([0-9]+\\.[0-9]+\\.[0-9]+(?:\\.[0-9]+)?)(?:-[A-Za-z0-9.-]+)?$"));
    const auto match = (local ? installed : stable).match(text);
    return match.hasMatch() ? QVersionNumber::fromString(match.captured(1)) : QVersionNumber{};
}

QUrl applyDownloadRoute(const QUrl& githubUrl, veyra::portable::DownloadRoute route) {
    if (route == veyra::portable::DownloadRoute::GitHub) return githubUrl;
    const QString raw = githubUrl.toString(QUrl::FullyEncoded);
    if (route == veyra::portable::DownloadRoute::GhProxy)
        return QUrl(QStringLiteral("https://gh-proxy.com/") + raw);
    if (route == veyra::portable::DownloadRoute::GhFast)
        return QUrl(QStringLiteral("https://ghfast.top/") + raw);
    return githubUrl;
}

QString formatMegabytes(qint64 bytes) {
    if (bytes <= 0) return {};
    return QString::number(double(bytes) / (1024.0 * 1024.0), 'f', 1) + QStringLiteral(" MB");
}

QString parseExpectedSha256(const QByteArray& body, const QString& fileName) {
    const QString text = QString::fromUtf8(body);
    const QStringList lines = text.split(QLatin1Char('\n'), Qt::SkipEmptyParts);
    static const QRegularExpression rx(QStringLiteral("^([0-9a-fA-F]{64})\\s+\\*?(.+)$"));
    for (const QString& raw : lines) {
        const auto m = rx.match(raw.trimmed());
        if (!m.hasMatch()) continue;
        const QString candidate = QFileInfo(m.captured(2).trimmed()).fileName();
        if (candidate.compare(fileName, Qt::CaseInsensitive) == 0)
            return m.captured(1).toLower();
    }
    return {};
}
QString routeLabel(veyra::portable::DownloadRoute route) {
    if (route == veyra::portable::DownloadRoute::GhProxy) return QStringLiteral("gh-proxy");
    if (route == veyra::portable::DownloadRoute::GhFast) return QStringLiteral("ghfast");
    return QStringLiteral("github");
}
}

UpdateChecker::UpdateChecker(QString currentVersion, QObject* parent, QUrl endpoint, int timeoutMs)
    : QObject(parent), currentVersion_(std::move(currentVersion)), endpoint_(std::move(endpoint)), timeoutMs_(timeoutMs),
      portable_(currentVersion_) {
    connect(this, &UpdateChecker::releaseChanged, &portable_, [this] { portable_.selectRelease(latestVersion_); });
    connect(&portable_, &PortableUpdate::notice, this, &UpdateChecker::notice);
    deadline_.setSingleShot(true);
    connect(&deadline_, &QTimer::timeout, this, [this] {
        if (reply_) { failure_ = QStringLiteral("timeout"); reply_->abort(); }
    });
    downloadDeadline_.setSingleShot(true);
}

UpdateChecker::~UpdateChecker() {
    deadline_.stop();
    if (reply_) {
        reply_->disconnect(this);
        reply_->abort();
    }
    resetDownloadState(true);
}

QString UpdateChecker::installerSizeText() const {
    return formatMegabytes(installerBytes_);
}

void UpdateChecker::startAutomaticCheck() {
    if (currentVersion_.endsWith(QLatin1String("-RadioSub")) || currentVersion_.contains(QLatin1String("-GameSub-"))) return;
    if (automaticScheduled_ || QCoreApplication::arguments().contains(QStringLiteral("--portable-update-probe"))) return;
    if (!endpoint_.isValid() || endpoint_.isEmpty()) return;
    automaticScheduled_ = true;
    QTimer::singleShot(2500, this, [this] {
        // A manual check made during startup already fulfils this run's check.
        if (!checking() && !manual_) check(false);
    });
}

void UpdateChecker::setDownloadRoute(veyra::portable::DownloadRoute route) {
    route_ = route;
    portable_.setDownloadRoute(route);
}

void UpdateChecker::setAutoDownload(bool enabled) {
    autoDownloadEnabled_ = enabled;
}

void UpdateChecker::check(bool manual) {
    // A private player must not be replaced by an official update without GameSub.
    if (currentVersion_.endsWith(QLatin1String("-RadioSub")) || currentVersion_.contains(QLatin1String("-GameSub-"))) return;
    if (checking()) { manual_ = manual_ || manual; return; }
    manual_ = manual;
    const QUrl target = endpoint_ == veyra::portable::releaseApiUrl() ? veyra::portable::releaseApiUrl(route_) : endpoint_;
    if (!target.isValid() || target.isEmpty()) {
        if (manual_) emit notice(tr("当前 KinoLens 未配置更新仓库，已禁用在线更新"), false);
        emit completed(QStringLiteral("disabled"));
        return;
    }
    request(target);
    emit checkingChanged();
}

void UpdateChecker::request(const QUrl& url) {
    usingMirror_ = url != endpoint_;
    body_.clear(); failure_.clear();
    QNetworkRequest request(url);
    request.setRawHeader("Accept", "application/vnd.github+json");
    request.setRawHeader("User-Agent", "KinoLens-Update-Check");
    request.setRawHeader("X-GitHub-Api-Version", "2022-11-28");
    request.setAttribute(QNetworkRequest::RedirectPolicyAttribute, usingMirror_
        ? QNetworkRequest::ManualRedirectPolicy : QNetworkRequest::NoLessSafeRedirectPolicy);
    request.setMaximumRedirectsAllowed(3);
    request.setTransferTimeout(timeoutMs_);
    reply_ = network_.get(request);
    qInfo().noquote() << "[update-check-start]" << (manual_ ? "manual" : "automatic") << url.host();
    reply_->setReadBufferSize(maxBody + 1);
    connect(reply_, &QIODevice::readyRead, this, [this] {
        body_ += reply_->read(maxBody + 1 - body_.size());
        if (body_.size() > maxBody) { failure_ = QStringLiteral("response-too-large"); reply_->abort(); }
    });
    connect(reply_, &QNetworkReply::finished, this, &UpdateChecker::finish);
    deadline_.start(timeoutMs_);
}

void UpdateChecker::finish() {
    deadline_.stop();
    auto* reply = reply_;
    if (reply->isOpen()) body_ += reply->read(maxBody + 1 - body_.size());
    if (body_.size() > maxBody) failure_ = QStringLiteral("response-too-large");
    const int status = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
    if (failure_.isEmpty() && (reply->error() != QNetworkReply::NoError || status != 200))
        failure_ = QStringLiteral("http-%1-network-%2").arg(status).arg(int(reply->error()));
    reply_ = nullptr;
    reply->deleteLater();
    QString result;
    if (failure_.isEmpty()) {
        QJsonParseError error;
        const auto document = QJsonDocument::fromJson(body_, &error);
        const auto obj = document.object();
        const auto tag = obj.value(QStringLiteral("tag_name")).toString();
        const auto remote = versionNumber(tag, false), local = versionNumber(currentVersion_, true);
        const QUrl url(obj.value(QStringLiteral("html_url")).toString());
        const auto slug = veyra::portable::updateRepoSlug();
        const bool validUrl = !slug.isEmpty()
            && url.scheme() == QStringLiteral("https") && url.host() == QStringLiteral("github.com")
            && url.userInfo().isEmpty() && url.port(-1) == -1 && !url.hasQuery() && !url.hasFragment()
            && url.path() == u'/' + slug + QStringLiteral("/releases/tag/") + tag;
        if (error.error != QJsonParseError::NoError || !document.isObject()
            || !obj.value(QStringLiteral("draft")).isBool() || obj.value(QStringLiteral("draft")).toBool()
            || !obj.value(QStringLiteral("prerelease")).isBool() || obj.value(QStringLiteral("prerelease")).toBool()
            || local.segmentCount() < 3 || local.segmentCount() > 4
            || remote.segmentCount() < 3 || remote.segmentCount() > 4 || !validUrl) {
            failure_ = QStringLiteral("invalid-release");
        } else if (QVersionNumber::compare(remote, local) > 0) {
            const bool versionChanged = (latestVersion_ != remote.toString());
            latestVersion_ = remote.toString();
            releaseUrl_ = url;
            installerName_.clear();
            installerUrl_ = QUrl{};
            checksumsUrl_ = QUrl{};
            installerBytes_ = 0;
            if (versionChanged) {
                updateReady_ = false;
                downloadFinalPath_.clear();
            }

            const QString expectedPrefix = u'/' + slug + QStringLiteral("/releases/download/");
            const auto assets = obj.value(QStringLiteral("assets")).toArray();
            for (const auto& entry : assets) {
                const auto a = entry.toObject();
                const QString name = a.value(QStringLiteral("name")).toString();
                const QUrl dlUrl(a.value(QStringLiteral("browser_download_url")).toString());
                const bool trustedAsset = dlUrl.scheme() == QStringLiteral("https")
                    && dlUrl.host() == QStringLiteral("github.com")
                    && dlUrl.path().startsWith(expectedPrefix);
                if (!trustedAsset) continue;
                if ((name.startsWith(QStringLiteral("KinoLens-"), Qt::CaseInsensitive)
                     || name.startsWith(QStringLiteral("VeyraMod-"), Qt::CaseInsensitive))
                    && name.endsWith(QStringLiteral("-win64-Setup.exe"), Qt::CaseInsensitive)) {
                    installerName_ = name;
                    installerUrl_ = dlUrl;
                    installerBytes_ = qint64(a.value(QStringLiteral("size")).toDouble(0));
                } else if (name.compare(QStringLiteral("SHA256SUMS.txt"), Qt::CaseInsensitive) == 0) {
                    checksumsUrl_ = dlUrl;
                }
            }

            emit releaseChanged();
            emit updateAvailable(latestVersion_);
            if (installerAvailable()) {
                if (checkCachedReadyInstaller()) {
                    emit downloadChanged();
                    emit updateReadyForRestart(latestVersion_);
                } else if (autoDownloadEnabled_ && !downloading_) {
                    beginDownload(true);
                }
            }
            result = QStringLiteral("available");
        } else {
            latestVersion_.clear();
            releaseUrl_ = QUrl{};
            installerName_.clear();
            installerUrl_ = QUrl{};
            checksumsUrl_ = QUrl{};
            installerBytes_ = 0;
            updateReady_ = false;
            downloadFinalPath_.clear();
            emit releaseChanged();
            emit downloadChanged();
            if (manual_) emit notice(tr("当前已是最新版本"), false);
            result = QStringLiteral("current");
        }
    }
    if (!failure_.isEmpty() && usingMirror_) {
        qInfo().noquote() << "[update-check] mirror fallback" << failure_;
        request(endpoint_);
        return;
    }
    if (!failure_.isEmpty()) {
        if (manual_) emit notice(tr("检查更新失败，请检查网络后重试"), true);
        result = failure_;
    }
    body_.clear();
    qInfo().noquote() << "[update-check]" << result;
    emit checkingChanged();
    emit completed(result);
}

void UpdateChecker::openRelease() {
    if (!releaseUrl_.isEmpty()) QDesktopServices::openUrl(releaseUrl_);
}

QNetworkAccessManager* UpdateChecker::ensureDownloadNetwork(bool fresh) {
    if (fresh && downloadNetwork_) {
        downloadNetwork_->clearConnectionCache();
        downloadNetwork_->clearAccessCache();
        downloadNetwork_->deleteLater();
        downloadNetwork_ = nullptr;
    }
    if (!downloadNetwork_) {
        downloadNetwork_ = new QNetworkAccessManager(this);
    }
    return downloadNetwork_;
}

void UpdateChecker::armDownloadDeadline(int ms, std::function<void()> onTimeout) {
    downloadDeadline_.stop();
    if (downloadDeadlineConn_) {
        disconnect(downloadDeadlineConn_);
        downloadDeadlineConn_ = {};
    }
    const uint64_t gen = downloadGeneration_;
    downloadDeadlineConn_ = connect(&downloadDeadline_, &QTimer::timeout, this, [this, gen, fn = std::move(onTimeout)] {
        if (gen != downloadGeneration_) return;
        fn();
    });
    downloadDeadline_.start(ms);
}

void UpdateChecker::resetDownloadState(bool removePartFile) {
    downloadDeadline_.stop();
    if (downloadDeadlineConn_) {
        disconnect(downloadDeadlineConn_);
        downloadDeadlineConn_ = {};
    }
    if (checksumReply_) {
        checksumReply_->disconnect(this);
        checksumReply_->abort();
        checksumReply_->deleteLater();
        checksumReply_ = nullptr;
    }
    if (downloadReply_) {
        downloadReply_->disconnect(this);
        downloadReply_->abort();
        downloadReply_->deleteLater();
        downloadReply_ = nullptr;
    }
    if (downloadNetwork_) {
        downloadNetwork_->clearConnectionCache();
        downloadNetwork_->clearAccessCache();
        downloadNetwork_->deleteLater();
        downloadNetwork_ = nullptr;
    }
    if (downloadFile_.isOpen()) downloadFile_.close();
    if (removePartFile && !downloadPartPath_.isEmpty()) QFile::remove(downloadPartPath_);
    downloadHash_.reset();
    downloadReceived_ = 0;
    downloading_ = false;
    downloadPercent_ = 0;
    downloadStatus_.clear();
}

void UpdateChecker::setBusyReasonProvider(std::function<QString()> provider) {
    busyReasonProvider_ = std::move(provider);
}

void UpdateChecker::downloadAndInstall() {
    if (updateReady_) {
        applyDownloadedUpdate();
        return;
    }
    if (downloading_) {
        if (downloadSilent_) {
            downloadSilent_ = false;
            qInfo().noquote() << "[auto-update] promoted background download to foreground";
            emit downloadChanged();
        }
        return;
    }
    if (!installerAvailable()) {
        openRelease();
        return;
    }
    if (checkCachedReadyInstaller()) {
        emit downloadChanged();
        applyDownloadedUpdate();
        return;
    }
    beginDownload(false);
}

bool UpdateChecker::verifyLocalInstaller(const QString& path, const QString& expectedSha256, QString* computedSha256) const {
    QFile f(path);
    if (!f.exists() || f.size() < 1024 * 1024) return false;
    if (!f.open(QIODevice::ReadOnly)) return false;
    if (f.read(2) != QByteArray("MZ", 2)) return false;
    f.seek(0);
    QCryptographicHash hasher(QCryptographicHash::Sha256);
    while (!f.atEnd()) {
        const QByteArray buf = f.read(1024 * 1024);
        if (buf.isEmpty()) break;
        hasher.addData(buf);
    }
    const QString actual = QString::fromLatin1(hasher.result().toHex()).toLower();
    if (computedSha256) *computedSha256 = actual;
    if (!expectedSha256.isEmpty() && actual != expectedSha256.toLower()) return false;
    return true;
}

bool UpdateChecker::checkCachedReadyInstaller() {
    if (!installerAvailable()) return false;
    const QString tempBase = QStandardPaths::writableLocation(QStandardPaths::TempLocation);
    const QString updateDir = QDir(tempBase).filePath(QStringLiteral("KinoLens-Updates"));
    const QString finalPath = QDir(updateDir).filePath(installerName_);
    const QString sidecarPath = finalPath + QStringLiteral(".sha256");
    if (!QFileInfo::exists(finalPath)) return false;
    if (installerBytes_ > 0 && QFileInfo(finalPath).size() != installerBytes_) return false;
    QString expected;
    QFile sidecar(sidecarPath);
    if (sidecar.open(QIODevice::ReadOnly)) {
        expected = QString::fromLatin1(sidecar.read(128)).trimmed().toLower();
        sidecar.close();
    } else if (checksumsUrl_.isValid()) {
        return false;
    }
    if (!verifyLocalInstaller(finalPath, expected)) return false;
    downloadFinalPath_ = finalPath;
    updateReady_ = true;
    downloading_ = false;
    downloadPercent_ = 100;
    downloadStatus_ = tr("新版本 %1 已就绪，重启即可更新").arg(latestVersion_);
    qInfo().noquote() << "[auto-update] cached installer verified ready:" << installerName_;
    return true;
}

void UpdateChecker::beginDownload(bool silentBackground) {
    if (downloading_ || !installerAvailable()) return;
    if (!silentBackground && busyReasonProvider_) {
        const QString reason = busyReasonProvider_();
        if (!reason.isEmpty()) {
            emit notice(reason, true);
            return;
        }
    }
    const QString tempBase = QStandardPaths::writableLocation(QStandardPaths::TempLocation);
    const QString updateDir = QDir(tempBase).filePath(QStringLiteral("KinoLens-Updates"));
    if (!QDir().mkpath(updateDir)) {
        if (!silentBackground) emit notice(tr("无法创建临时更新目录，请检查磁盘权限"), true);
        return;
    }
    downloadFinalPath_ = QDir(updateDir).filePath(installerName_);
    downloadPartPath_ = downloadFinalPath_ + QStringLiteral(".part");
    ++downloadGeneration_;
    downloadSilent_ = silentBackground;
    updateReady_ = false;
    downloadCancelled_ = false;
    downloadResumeAttempts_ = 0;
    downloadResumeOffset_ = 0;
    speedSampleBytes_ = 0;
    speedBytesPerSec_ = 0.0;
    speedTimer_.invalidate();
    expectedSha256_.clear();
    downloading_ = true;
    downloadPercent_ = 0;
    downloadStatus_ = silentBackground ? tr("正在后台下载更新包…") : tr("正在准备下载更新包…");
    ensureDownloadNetwork(true);
    qInfo().noquote() << "[auto-update] start"
                      << "mode=" << (silentBackground ? "background" : "foreground")
                      << "version=" << latestVersion_
                      << "route=" << routeLabel(route_)
                      << "file=" << installerName_
                      << "checksums=" << checksumsUrl_.isValid();
    emit downloadChanged();

    if (checksumsUrl_.isValid()) {
        fetchChecksums(route_);
    } else {
        startInstallerDownload(route_, false);
    }
}

void UpdateChecker::cancelDownload() {
    if (!downloading_) return;
    ++downloadGeneration_;
    downloadCancelled_ = true;
    downloadSilent_ = false;
    qInfo().noquote() << "[auto-update] cancelled by user";
    resetDownloadState(true);
    emit downloadChanged();
    emit notice(tr("已取消下载更新"), false);
}

void UpdateChecker::fetchChecksums(veyra::portable::DownloadRoute route) {
    downloadDeadline_.stop();
    if (checksumReply_) {
        checksumReply_->disconnect(this);
        checksumReply_->abort();
        checksumReply_->deleteLater();
        checksumReply_ = nullptr;
    }
    downloadStatus_ = tr("正在获取校验清单…");
    emit downloadChanged();
    const QUrl target = applyDownloadRoute(checksumsUrl_, route);
    QNetworkRequest req(target);
    req.setRawHeader("User-Agent", "KinoLens-Auto-Updater");
    req.setAttribute(QNetworkRequest::Http2AllowedAttribute, false);
    req.setAttribute(QNetworkRequest::CacheLoadControlAttribute, QNetworkRequest::AlwaysNetwork);
    req.setAttribute(QNetworkRequest::RedirectPolicyAttribute, QNetworkRequest::NoLessSafeRedirectPolicy);
    req.setMaximumRedirectsAllowed(5);
    req.setTransferTimeout(8000);
    qInfo().noquote() << "[auto-update] fetch-checksums route=" << routeLabel(route) << "host=" << target.host();
    const uint64_t gen = downloadGeneration_;
    QNetworkReply* expected = ensureDownloadNetwork(false)->get(req);
    checksumReply_ = expected;
    connect(expected, &QNetworkReply::finished, this, [this, route, gen, expected] {
        if (gen != downloadGeneration_ || expected != checksumReply_) {
            expected->deleteLater();
            return;
        }
        downloadDeadline_.stop();
        checksumReply_ = nullptr;
        const int status = expected->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
        const auto err = expected->error();
        const QString errStr = expected->errorString();
        const QByteArray data = (err == QNetworkReply::NoError && status == 200)
            ? expected->read(maxChecksumsBody) : QByteArray{};
        expected->deleteLater();
        qInfo().noquote() << "[auto-update] checksums finished route=" << routeLabel(route)
                          << "status=" << status << "err=" << int(err)
                          << "bytes=" << data.size() << (err != QNetworkReply::NoError ? errStr : QString{});
        if (downloadCancelled_) return;
        if (!data.isEmpty()) {
            expectedSha256_ = parseExpectedSha256(data, installerName_);
            startInstallerDownload(route, false);
            return;
        }
        if (route != veyra::portable::DownloadRoute::GitHub) {
            ensureDownloadNetwork(true);
            fetchChecksums(veyra::portable::DownloadRoute::GitHub);
            return;
        }
        // Checksums unavailable; still proceed with installer download + PE header verification.
        qWarning().noquote() << "[auto-update] checksums unavailable, proceeding with PE check only";
        startInstallerDownload(route_, false);
    });
    armDownloadDeadline(8000, [this, route] {
        if (!checksumReply_) return;
        qWarning().noquote() << "[auto-update] checksums timeout (8s) route=" << routeLabel(route);
        auto* stale = checksumReply_;
        checksumReply_ = nullptr;
        stale->disconnect(this);
        stale->abort();
        stale->deleteLater();
        ensureDownloadNetwork(true);
        if (route != veyra::portable::DownloadRoute::GitHub) {
            fetchChecksums(veyra::portable::DownloadRoute::GitHub);
        } else {
            startInstallerDownload(route_, false);
        }
    });
}

void UpdateChecker::startInstallerDownload(veyra::portable::DownloadRoute route, bool resume) {
    downloadDeadline_.stop();
    if (downloadReply_) {
        downloadReply_->disconnect(this);
        downloadReply_->abort();
        downloadReply_->deleteLater();
        downloadReply_ = nullptr;
    }
    if (downloadFile_.isOpen()) downloadFile_.close();

    qint64 existingSize = 0;
    if (resume && QFileInfo::exists(downloadPartPath_)) {
        existingSize = QFileInfo(downloadPartPath_).size();
        if (installerBytes_ > 0 && existingSize >= installerBytes_) existingSize = 0;
    }
    downloadResumeOffset_ = existingSize;
    if (existingSize == 0) QFile::remove(downloadPartPath_);

    downloadFile_.setFileName(downloadPartPath_);
    const QIODevice::OpenMode mode = existingSize > 0
        ? (QIODevice::WriteOnly | QIODevice::Append)
        : (QIODevice::WriteOnly | QIODevice::Truncate);
    if (!downloadFile_.open(mode)) {
        const bool silent = downloadSilent_;
        resetDownloadState(true);
        emit downloadChanged();
        if (!silent) emit notice(tr("无法写入更新临时文件，请检查磁盘空间"), true);
        return;
    }
    downloadReceived_ = existingSize;
    downloadUsingMirror_ = (route != veyra::portable::DownloadRoute::GitHub);
    speedTimer_.start();
    speedSampleBytes_ = 0;
    speedBytesPerSec_ = 0.0;
    if (installerBytes_ > 0 && downloadReceived_ > 0) {
        downloadPercent_ = int((std::min)(qint64(99), downloadReceived_ * 100 / installerBytes_));
    } else if (existingSize == 0) {
        downloadPercent_ = 0;
    }
    downloadStatus_ = existingSize > 0
        ? tr("正在从 %1 断点续传…").arg(formatMegabytes(existingSize))
        : (downloadUsingMirror_ ? tr("正在通过镜像线路下载更新包…") : tr("正在下载更新包…"));
    emit downloadChanged();

    const QUrl target = applyDownloadRoute(installerUrl_, route);
    QNetworkRequest req(target);
    req.setRawHeader("User-Agent", "KinoLens-Auto-Updater");
    req.setRawHeader("Accept-Encoding", "identity");
    if (existingSize > 0) {
        req.setRawHeader("Range", QByteArray("bytes=") + QByteArray::number(existingSize) + "-");
    }
    req.setAttribute(QNetworkRequest::Http2AllowedAttribute, false);
    req.setAttribute(QNetworkRequest::CacheLoadControlAttribute, QNetworkRequest::AlwaysNetwork);
    req.setAttribute(QNetworkRequest::RedirectPolicyAttribute, QNetworkRequest::NoLessSafeRedirectPolicy);
    req.setMaximumRedirectsAllowed(6);
    req.setTransferTimeout(25000);
    qInfo().noquote() << "[auto-update] download-installer route=" << routeLabel(route)
                      << "host=" << target.host()
                      << "resumeFrom=" << existingSize
                      << "attempt=" << downloadResumeAttempts_;
    const uint64_t gen = downloadGeneration_;
    QNetworkReply* expected = ensureDownloadNetwork(false)->get(req);
    downloadReply_ = expected;
    downloadReply_->setReadBufferSize(512 * 1024);

    auto responseChecked = std::make_shared<bool>(false);
    connect(expected, &QIODevice::readyRead, this, [this, gen, expected, responseChecked] {
        if (gen != downloadGeneration_ || expected != downloadReply_ || !downloadFile_.isOpen()) return;
        const int status = expected->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
        if (status >= 300 && status < 400) return;
        if (!*responseChecked) {
            *responseChecked = true;
            if (downloadResumeOffset_ > 0 && status == 200) {
                qInfo().noquote() << "[auto-update] server returned 200 ignoring Range, restarting from 0";
                downloadFile_.close();
                downloadResumeOffset_ = 0;
                downloadReceived_ = 0;
                downloadFile_.setFileName(downloadPartPath_);
                if (!downloadFile_.open(QIODevice::WriteOnly | QIODevice::Truncate)) {
                    expected->abort();
                    return;
                }
            }
        }
        const QByteArray chunk = expected->readAll();
        if (chunk.isEmpty()) return;
        downloadDeadline_.start(20000);
        if (downloadFile_.write(chunk) != chunk.size()) {
            expected->abort();
            return;
        }
        downloadReceived_ += chunk.size();
        speedSampleBytes_ += chunk.size();
        const qint64 elapsedMs = speedTimer_.elapsed();
        if (elapsedMs >= 500) {
            speedBytesPerSec_ = double(speedSampleBytes_) * 1000.0 / double(elapsedMs);
            speedSampleBytes_ = 0;
            speedTimer_.restart();
        }
        const qint64 headerTotal = expected->header(QNetworkRequest::ContentLengthHeader).toLongLong();
        const qint64 total = (status == 206 && installerBytes_ > 0)
            ? installerBytes_
            : (headerTotal > 0 ? headerTotal + downloadResumeOffset_ : installerBytes_);
        const QString speedText = speedBytesPerSec_ > 1024.0
            ? QStringLiteral(" · %1/s").arg(formatMegabytes(qint64(speedBytesPerSec_)))
            : QString{};
        if (total > 0) {
            const int pct = int((std::min)(qint64(99), downloadReceived_ * 100 / total));
            downloadPercent_ = pct;
            downloadStatus_ = tr("正在下载更新包 %1 / %2 (%3%)%4")
                .arg(formatMegabytes(downloadReceived_), formatMegabytes(total))
                .arg(pct).arg(speedText);
        } else {
            downloadStatus_ = tr("正在下载更新包 %1%2…").arg(formatMegabytes(downloadReceived_), speedText);
        }
        emit downloadChanged();
    });

    connect(expected, &QNetworkReply::finished, this, [this, gen, expected] {
        if (gen != downloadGeneration_ || expected != downloadReply_) {
            expected->deleteLater();
            return;
        }
        finishInstallerDownload();
    });

    armDownloadDeadline(20000, [this, route] {
        if (!downloadReply_) return;
        qWarning().noquote() << "[auto-update] installer download stalled (20s no data) received=" << downloadReceived_;
        auto* stale = downloadReply_;
        downloadReply_ = nullptr;
        stale->disconnect(this);
        stale->abort();
        stale->deleteLater();
        if (downloadFile_.isOpen()) downloadFile_.close();
        ensureDownloadNetwork(true);
        if (downloadReceived_ > 0 && downloadResumeAttempts_ < 3) {
            ++downloadResumeAttempts_;
            startInstallerDownload(route, true);
            return;
        }
        if (!downloadPartPath_.isEmpty()) QFile::remove(downloadPartPath_);
        if (downloadUsingMirror_) {
            qInfo().noquote() << "[auto-update] stalled on mirror, falling back to GitHub direct";
            downloadResumeAttempts_ = 0;
            startInstallerDownload(veyra::portable::DownloadRoute::GitHub, false);
        } else {
            const bool silent = downloadSilent_;
            resetDownloadState(true);
            emit downloadChanged();
            if (!silent) emit notice(tr("更新包下载超时，请检查网络或切换下载线路后重试"), true);
        }
    });
}

void UpdateChecker::finishInstallerDownload() {
    downloadDeadline_.stop();
    auto* reply = downloadReply_;
    downloadReply_ = nullptr;
    if (!reply) return;

    if (downloadCancelled_) {
        reply->deleteLater();
        return;
    }

    const int status = reply->attribute(QNetworkRequest::HttpStatusCodeAttribute).toInt();
    const auto err = reply->error();
    const QString errStr = reply->errorString();
    const bool ok = (err == QNetworkReply::NoError) && (status == 200 || status == 206);
    if (ok && downloadFile_.isOpen()) {
        const QByteArray tail = reply->readAll();
        if (!tail.isEmpty()) {
            downloadFile_.write(tail);
            downloadReceived_ += tail.size();
        }
    }
    if (downloadFile_.isOpen()) {
        downloadFile_.flush();
        downloadFile_.close();
    }
    reply->deleteLater();
    qInfo().noquote() << "[auto-update] installer finished status=" << status
                      << "err=" << int(err) << "received=" << downloadReceived_
                      << (err != QNetworkReply::NoError ? errStr : QString{});

    const bool incomplete = (installerBytes_ > 0 && downloadReceived_ < installerBytes_);
    if (!ok || downloadReceived_ < 1024 * 1024 || incomplete) {
        if (downloadReceived_ > 0 && downloadResumeAttempts_ < 3) {
            ++downloadResumeAttempts_;
            ensureDownloadNetwork(true);
            startInstallerDownload(downloadUsingMirror_ ? route_ : veyra::portable::DownloadRoute::GitHub, true);
            return;
        }
        if (downloadUsingMirror_) {
            qInfo().noquote() << "[auto-update] mirror download failed, falling back to GitHub direct";
            downloadResumeAttempts_ = 0;
            ensureDownloadNetwork(true);
            startInstallerDownload(veyra::portable::DownloadRoute::GitHub, false);
            return;
        }
        const bool silent = downloadSilent_;
        resetDownloadState(true);
        emit downloadChanged();
        if (!silent) emit notice(tr("更新包下载失败，可尝试在设置中切换下载线路或手动前往发布页下载"), true);
        return;
    }

    // Verify full-file PE executable header ("MZ") and SHA-256 digest from disk.
    QString actualSha;
    if (!verifyLocalInstaller(downloadPartPath_, expectedSha256_, &actualSha)) {
        const bool peOk = verifyLocalInstaller(downloadPartPath_, {});
        if (!peOk) {
            if (downloadUsingMirror_) {
                downloadResumeAttempts_ = 0;
                ensureDownloadNetwork(true);
                startInstallerDownload(veyra::portable::DownloadRoute::GitHub, false);
                return;
            }
            const bool silent = downloadSilent_;
            resetDownloadState(true);
            emit downloadChanged();
            if (!silent) emit notice(tr("下载的安装包格式异常，请稍后重试或前往发布页下载"), true);
            return;
        }
        if (downloadUsingMirror_) {
            qWarning().noquote() << "[auto-update] mirror SHA-256 mismatch, falling back to GitHub direct";
            downloadResumeAttempts_ = 0;
            ensureDownloadNetwork(true);
            if (checksumsUrl_.isValid()) {
                fetchChecksums(veyra::portable::DownloadRoute::GitHub);
            } else {
                startInstallerDownload(veyra::portable::DownloadRoute::GitHub, false);
            }
            return;
        }
        const bool silent = downloadSilent_;
        resetDownloadState(true);
        emit downloadChanged();
        if (!silent) emit notice(tr("更新包 SHA-256 校验失败，已自动丢弃，请重试"), true);
        return;
    }

    QFile::remove(downloadFinalPath_);
    if (!QFile::rename(downloadPartPath_, downloadFinalPath_)) {
        const bool silent = downloadSilent_;
        resetDownloadState(true);
        emit downloadChanged();
        if (!silent) emit notice(tr("准备安装文件失败，请检查临时目录权限"), true);
        return;
    }

    if (!actualSha.isEmpty()) {
        QFile sidecar(downloadFinalPath_ + QStringLiteral(".sha256"));
        if (sidecar.open(QIODevice::WriteOnly | QIODevice::Truncate)) {
            sidecar.write(actualSha.toLatin1());
            sidecar.close();
        }
    }

    const bool wasSilent = downloadSilent_;
    downloadSilent_ = false;
    downloading_ = false;
    updateReady_ = true;
    downloadPercent_ = 100;
    downloadStatus_ = tr("新版本 %1 已就绪，重启即可更新").arg(latestVersion_);
    qInfo().noquote() << "[auto-update] installer ready version=" << latestVersion_ << "silent=" << wasSilent;
    emit downloadChanged();

    if (wasSilent) {
        emit updateReadyForRestart(latestVersion_);
        return;
    }
    applyDownloadedUpdate();
}

void UpdateChecker::applyDownloadedUpdate() {
    if (!verifyLocalInstaller(downloadFinalPath_, {})) {
        updateReady_ = false;
        emit downloadChanged();
        if (installerAvailable()) beginDownload(false);
        else openRelease();
        return;
    }
    if (busyReasonProvider_) {
        const QString reason = busyReasonProvider_();
        if (!reason.isEmpty()) {
            emit notice(reason, true);
            return;
        }
    }

    const QString installDir = QDir::toNativeSeparators(QCoreApplication::applicationDirPath());
#ifdef _WIN32
    const std::wstring installerPathW = QDir::toNativeSeparators(downloadFinalPath_).toStdWString();
    const std::wstring paramsW = QStringLiteral("/SILENT /CLOSEAPPLICATIONS /DIR=\"%1\" /AUTOSTART=1")
        .arg(installDir).toStdWString();
    SHELLEXECUTEINFOW sei{};
    sei.cbSize = sizeof(sei);
    sei.fMask = SEE_MASK_NOCLOSEPROCESS;
    sei.lpVerb = L"open";
    sei.lpFile = installerPathW.c_str();
    sei.lpParameters = paramsW.c_str();
    sei.nShow = SW_SHOWNORMAL;
    if (!ShellExecuteExW(&sei)) {
        const DWORD err = GetLastError();
        if (err == ERROR_CANCELLED) {
            emit notice(tr("已取消安装更新"), false);
        } else {
            emit notice(tr("无法启动安装程序，请手动前往发布页下载更新"), true);
        }
        return;
    }
    if (sei.hProcess) {
        CloseHandle(sei.hProcess);
    }
#else
    const QStringList args{
        QStringLiteral("/SILENT"),
        QStringLiteral("/CLOSEAPPLICATIONS"),
        QStringLiteral("/DIR=%1").arg(installDir),
        QStringLiteral("/AUTOSTART=1")
    };
    if (!QProcess::startDetached(downloadFinalPath_, args)) {
        emit notice(tr("无法启动安装程序，请手动前往发布页下载更新"), true);
        return;
    }
#endif

    emit notice(tr("正在重启并应用更新…"), false);
    QTimer::singleShot(350, this, [] { QCoreApplication::quit(); });
}
}
