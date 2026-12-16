// Unified modern minimalist toast notification banner.
import QtQuick
import QtQuick.Layouts

Rectangle {
    id: toastRoot
    // Over the picture: cut out of the video window.
    objectName: "videoCover"
    property string message: ""
    property bool isError: false
    property bool isWarning: false
    property bool on: false
    property real maxWidth: 520

    readonly property bool multiLine: toastText.lineCount > 1
    readonly property color accentColor: isError ? Theme.err : isWarning ? Theme.warn : Theme.ok
    property real coverRadius: radius

    width: Math.min(toastRow.implicitWidth + 28, Math.max(180, maxWidth))
    height: Math.max(36, toastRow.implicitHeight + 16)
    radius: multiLine ? 12 : Math.round(height / 2)
    color: Theme.light ? "#FFFFFF" : Theme.dusk ? "#1E1C33" : "#1B1B21"
    border.width: 1
    border.color: (isError || isWarning)
                ? Qt.rgba(accentColor.r, accentColor.g, accentColor.b, Theme.light ? 0.34 : 0.42)
                : (Theme.light ? Qt.rgba(0.059, 0.090, 0.165, 0.11) : Qt.rgba(1, 1, 1, 0.12))

    opacity: on ? 1 : 0
    visible: opacity > 0.01
    Behavior on opacity { NumberAnimation { duration: Theme.d(170); easing.type: Easing.OutCubic } }

    property real rawShiftY: on ? 0 : -8
    Behavior on rawShiftY { NumberAnimation { duration: Theme.d(200); easing.type: Easing.OutCubic } }
    transform: Translate { y: Math.round(toastRoot.rawShiftY) }

    Rectangle {
        z: -1
        anchors.fill: parent
        anchors.topMargin: 1
        anchors.bottomMargin: -1
        radius: toastRoot.radius
        color: Theme.light ? Qt.rgba(0.059, 0.090, 0.165, 0.05) : Qt.rgba(0, 0, 0, 0.24)
    }

    function show(msg, error = false, warning = false) {
        toastRoot.message = msg
        toastRoot.isError = !!error
        toastRoot.isWarning = !!warning
        toastRoot.on = true
        toastTimer.restart()
    }
    function dismiss() {
        toastRoot.on = false
        toastTimer.stop()
    }

    Timer {
        id: toastTimer
        interval: toastRoot.isWarning ? 6500 : 2800
        running: toastRoot.on && !toastHover.hovered
        onTriggered: toastRoot.on = false
    }

    RowLayout {
        id: toastRow
        anchors.centerIn: parent
        width: Math.min(implicitWidth, Math.max(120, toastRoot.maxWidth - 28))
        spacing: 9

        Rectangle {
            implicitWidth: 18
            implicitHeight: 18
            radius: 9
            color: Qt.rgba(toastRoot.accentColor.r, toastRoot.accentColor.g, toastRoot.accentColor.b, Theme.light ? 0.13 : 0.20)
            VIcon {
                anchors.centerIn: parent
                name: toastRoot.isError ? "x" : toastRoot.isWarning ? "info" : "check"
                size: 11
                strokeWidth: 2.2
                color: toastRoot.accentColor
            }
        }

        Text {
            id: toastText
            Layout.fillWidth: true
            Layout.minimumWidth: 0
            text: toastRoot.message
            color: Theme.t1
            font.family: Theme.fontUi
            font.pixelSize: 12
            font.weight: Font.Medium
            renderType: Theme.textRender
            wrapMode: Text.WordWrap
            maximumLineCount: 3
            elide: Text.ElideRight
        }
    }

    HoverHandler { id: toastHover; cursorShape: Qt.PointingHandCursor }
    TapHandler { onTapped: toastRoot.dismiss() }
}
