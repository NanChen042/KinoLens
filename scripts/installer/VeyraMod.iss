; VeyraMod Windows Installer (Inno Setup 6)
; Modern single-card installer & silent in-place updater.
; Preserves existing runtime/, runtime_local/, GameSub/, logs/, and user data on upgrade/uninstall.

#ifndef StageDir
  #error StageDir must be defined via /DStageDir=...
#endif
#ifndef OutputDir
  #error OutputDir must be defined via /DOutputDir=...
#endif
#ifndef AppVersion
  #define AppVersion "2.2.6.2-mod"
#endif
#ifndef NumericVersion
  #define NumericVersion "2.2.6.2"
#endif
#ifndef OutputBaseName
  #define OutputBaseName "VeyraMod-" + AppVersion + "-win64-Setup"
#endif
#ifndef AppIcon
  #define AppIcon "..\..\assets\veyra.ico"
#endif

[Setup]
AppId={{7B6A9F12-4D3C-4E81-A95B-2C1E8D04F6A1}}
AppName=VeyraMod
AppVersion={#AppVersion}
AppVerName=VeyraMod {#AppVersion}
AppPublisher=VeyraMod (NanChen042)
AppPublisherURL=https://github.com/NanChen042/VeyraMod
AppSupportURL=https://github.com/NanChen042/VeyraMod/issues
AppUpdatesURL=https://github.com/NanChen042/VeyraMod/releases
DefaultDirName={code:DefaultInstallDir}
DefaultGroupName=VeyraMod
PrivilegesRequired=lowest
ArchitecturesAllowed=x64
ArchitecturesInstallIn64BitMode=x64
MinVersion=10.0.19041
SetupMutex=VeyraMod.Windows.Setup
DisableWelcomePage=no
DisableDirPage=no
DisableReadyPage=yes
DisableProgramGroupPage=yes
UsePreviousAppDir=yes
UsePreviousTasks=yes
DirExistsWarning=no
AllowRootDirectory=no
CloseApplications=yes
CloseApplicationsFilter=veyra_qml_ui.exe,veyra_frame_analyzer.exe
RestartApplications=no
UninstallDisplayName=VeyraMod
UninstallDisplayIcon={app}\veyra_qml_ui.exe
SetupIconFile={#AppIcon}
WizardStyle=modern
Compression=lzma2/max
SolidCompression=yes
OutputDir={#OutputDir}
OutputBaseFilename={#OutputBaseName}
VersionInfoVersion={#NumericVersion}
VersionInfoProductName=VeyraMod
VersionInfoDescription=VeyraMod 安装程序 ({#AppVersion})
VersionInfoCompany=VeyraMod (NanChen042)

[Languages]
Name: "zhcn"; MessagesFile: "compiler:Default.isl,ChineseSimplified.isl"

[Files]
Source: "{#StageDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
Source: "assets\hero-logo.bmp"; Flags: dontcopy
Source: "assets\btn-primary.bmp"; Flags: dontcopy
Source: "assets\btn-secondary.bmp"; Flags: dontcopy
Source: "assets\badge-upgrade.bmp"; Flags: dontcopy
Source: "assets\progress-track.bmp"; Flags: dontcopy
Source: "assets\progress-fill.bmp"; Flags: dontcopy

[Icons]
Name: "{group}\VeyraMod"; Filename: "{app}\veyra_qml_ui.exe"; WorkingDir: "{app}"
Name: "{group}\卸载 VeyraMod"; Filename: "{uninstallexe}"
Name: "{userdesktop}\VeyraMod"; Filename: "{app}\veyra_qml_ui.exe"; WorkingDir: "{app}"; Check: WantsDesktopIcon

[Run]
Filename: "{app}\veyra_qml_ui.exe"; WorkingDir: "{app}"; Flags: nowait skipifsilent; Check: WantsInteractiveLaunch
Filename: "{app}\veyra_qml_ui.exe"; WorkingDir: "{app}"; Flags: nowait skipifnotsilent; Check: WantsSilentRelaunch

[Code]
const
  DWMWA_BORDER_COLOR  = 34;
  DWMWA_CAPTION_COLOR = 35;
  DWMWA_TEXT_COLOR    = 36;

  COLOR_BG_WHITE      = $00FFFFFF;
  COLOR_BG_DRAWER     = $00FAF8F7;  { #F7F8FA in BGR }
  COLOR_DIVIDER       = $00EBE7E5;  { #E5E7EB in BGR }
  COLOR_TEXT_DARK     = $00271811;  { #111827 in BGR }
  COLOR_TEXT_MUTED    = $0080726B;  { #6B7280 in BGR }
  COLOR_TEXT_SUBTLE   = $00AFA39C;  { #9CA3AF in BGR }
  COLOR_TEXT_WARM     = $000C41C2;  { #C2410C in BGR }
  COLOR_ACCENT        = $002C6BFF;  { #FF6B2C in BGR }

function DwmSetWindowAttribute(hwnd: HWND; dwAttribute: DWORD; var pvAttribute: Integer; cbAttribute: DWORD): LongInt;
  external 'DwmSetWindowAttribute@dwmapi.dll stdcall delayload';

var
  ReadyPanel: TPanel;
  DrawerPanel: TPanel;
  InstallPanel: TPanel;
  FinishPanel: TPanel;

  UpgradeBadgeBg: TBitmapImage;
  UpgradeBadgeLabel: TLabel;
  ActionBtnLabel: TLabel;
  DrawerToggleLabel: TLabel;
  PathHintLabel: TLabel;

  PathEdit: TEdit;
  DesktopCheck: TNewCheckBox;
  LaunchCheck: TNewCheckBox;

  InstallTitleLabel: TLabel;
  InstallStatusLabel: TLabel;
  ProgressFillImg: TBitmapImage;
  ProgressPercentLabel: TLabel;

  FinishTitleLabel: TLabel;
  FinishSubLabel: TLabel;

  DrawerOpen: Boolean;
  IsUpgradeInstall: Boolean;
  ProgressMaxWidth: Integer;
  LaunchAfterFinish: Boolean;

function DefaultInstallDir(Param: String): String;
begin
  if DirExists('D:\') then
    Result := 'D:\Game\VeyraMod'
  else
    Result := ExpandConstant('{localappdata}\Programs\VeyraMod');
end;

function WantsSilentRelaunch: Boolean;
begin
  Result := ExpandConstant('{param:AUTOSTART|0}') = '1';
end;

function WantsDesktopIcon: Boolean;
begin
  if WizardSilent then
    Result := False
  else if DesktopCheck <> nil then
    Result := DesktopCheck.Checked
  else
    Result := True;
end;

function WantsInteractiveLaunch: Boolean;
begin
  Result := LaunchAfterFinish;
end;

function DetectExistingInstall(const Dir: String): Boolean;
begin
  Result := (Length(Dir) > 3) and FileExists(AddBackslash(Dir) + 'veyra_qml_ui.exe');
end;

procedure RefreshReadyState;
var
  Dir: String;
begin
  if ReadyPanel = nil then Exit;
  Dir := Trim(WizardForm.DirEdit.Text);
  if (PathEdit <> nil) and (Trim(PathEdit.Text) <> '') then
    Dir := Trim(PathEdit.Text);

  IsUpgradeInstall := DetectExistingInstall(Dir);

  if UpgradeBadgeBg <> nil then UpgradeBadgeBg.Visible := IsUpgradeInstall;
  if UpgradeBadgeLabel <> nil then UpgradeBadgeLabel.Visible := IsUpgradeInstall;

  if IsUpgradeInstall then
  begin
    if ActionBtnLabel <> nil then ActionBtnLabel.Caption := '立即升级';
    if PathHintLabel <> nil then PathHintLabel.Caption := '将升级至 ' + Dir;
  end
  else
  begin
    if ActionBtnLabel <> nil then ActionBtnLabel.Caption := '立即安装';
    if PathHintLabel <> nil then PathHintLabel.Caption := '将安装至 ' + Dir;
  end;
end;

procedure OnDrawerToggleClick(Sender: TObject);
begin
  DrawerOpen := not DrawerOpen;
  if DrawerPanel <> nil then DrawerPanel.Visible := DrawerOpen;
  if DrawerOpen then
  begin
    WizardForm.ClientHeight := ScaleY(474);
    DrawerToggleLabel.Caption := '收起安装选项  ∧';
    DrawerToggleLabel.Font.Color := COLOR_ACCENT;
  end
  else
  begin
    WizardForm.ClientHeight := ScaleY(368);
    DrawerToggleLabel.Caption := '自定义安装选项  ∨';
    DrawerToggleLabel.Font.Color := COLOR_TEXT_MUTED;
  end;
end;

procedure OnPathEditChange(Sender: TObject);
begin
  RefreshReadyState;
end;

procedure OnBrowseClick(Sender: TObject);
var
  Dir: String;
begin
  Dir := Trim(PathEdit.Text);
  if Dir = '' then Dir := WizardForm.DirEdit.Text;
  if BrowseForFolder('选择 VeyraMod 安装目录', Dir, True) then
  begin
    PathEdit.Text := Dir;
    WizardForm.DirEdit.Text := Dir;
    RefreshReadyState;
  end;
end;

procedure OnInstallButtonClick(Sender: TObject);
var
  Dir: String;
begin
  Dir := Trim(PathEdit.Text);
  if (Dir = '') or (Length(Dir) <= 3) then
  begin
    MsgBox('请选择一个有效的安装目录（不能直接安装在盘符根目录）。', mbError, MB_OK);
    if not DrawerOpen then OnDrawerToggleClick(nil);
    Exit;
  end;
  WizardForm.DirEdit.Text := Dir;
  IsUpgradeInstall := DetectExistingInstall(Dir);
  if DrawerOpen then OnDrawerToggleClick(nil);
  WizardForm.NextButton.OnClick(WizardForm.NextButton);
end;

procedure OnFinishLaunchClick(Sender: TObject);
begin
  LaunchAfterFinish := True;
  WizardForm.NextButton.OnClick(WizardForm.NextButton);
end;

procedure OnFinishCloseClick(Sender: TObject);
begin
  LaunchAfterFinish := False;
  WizardForm.NextButton.OnClick(WizardForm.NextButton);
end;

procedure ApplySeamlessTitleBar;
var
  CaptionColor: Integer;
  TextColor: Integer;
  BorderColor: Integer;
begin
  CaptionColor := COLOR_BG_WHITE;
  TextColor := COLOR_TEXT_SUBTLE;
  BorderColor := COLOR_DIVIDER;
  try
    DwmSetWindowAttribute(WizardForm.Handle, DWMWA_CAPTION_COLOR, CaptionColor, 4);
    DwmSetWindowAttribute(WizardForm.Handle, DWMWA_TEXT_COLOR, TextColor, 4);
    DwmSetWindowAttribute(WizardForm.Handle, DWMWA_BORDER_COLOR, BorderColor, 4);
  except
  end;
end;

function CreateCenteredLabel(AParent: TWinControl; ATop, AHeight: Integer; const ACaption: String;
  AFontSize: Integer; AColor: TColor; ABold: Boolean): TLabel;
begin
  Result := TLabel.Create(WizardForm);
  Result.Parent := AParent;
  Result.AutoSize := False;
  Result.Transparent := True;
  Result.Left := 0;
  Result.Top := ATop;
  Result.Width := AParent.Width;
  Result.Height := AHeight;
  Result.Alignment := taCenter;
  Result.Layout := tlCenter;
  Result.Font.Name := 'Microsoft YaHei UI';
  Result.Font.Size := AFontSize;
  Result.Font.Color := AColor;
  if ABold then Result.Font.Style := [fsBold];
  Result.Caption := ACaption;
end;

function CreateLogo(AParent: TWinControl; ATop: Integer; const FileName: String): TBitmapImage;
var
  SizePx: Integer;
begin
  SizePx := ScaleX(84);
  Result := TBitmapImage.Create(WizardForm);
  Result.Parent := AParent;
  Result.Left := (AParent.Width - SizePx) div 2;
  Result.Top := ATop;
  Result.Width := SizePx;
  Result.Height := SizePx;
  Result.Stretch := True;
  Result.Bitmap.LoadFromFile(ExpandConstant('{tmp}\') + FileName);
end;

procedure InitializeWizard;
var
  CW, CH, DrawerH: Integer;
  BtnW, BtnH, BtnLeft, BtnTop: Integer;
  BadgeW, BadgeH, BadgeLeft, BadgeTop: Integer;
  TrackW, TrackH, TrackLeft, TrackTop: Integer;
  PrimaryBtnImg, FinishBtnImg, BrowseBtnImg, TrackImg: TBitmapImage;
  BrowseLabel, FinishBtnLabel, FinishCloseLabel, PathTitle: TLabel;
  Divider: TPanel;
begin
  if WizardSilent then Exit;

  ExtractTemporaryFile('hero-logo.bmp');
  ExtractTemporaryFile('btn-primary.bmp');
  ExtractTemporaryFile('btn-secondary.bmp');
  ExtractTemporaryFile('badge-upgrade.bmp');
  ExtractTemporaryFile('progress-track.bmp');
  ExtractTemporaryFile('progress-fill.bmp');

  ApplySeamlessTitleBar;

  WizardForm.BorderStyle := bsSingle;
  WizardForm.BorderIcons := [biSystemMenu, biMinimize];
  WizardForm.Caption := ' ';
  WizardForm.Color := COLOR_BG_WHITE;

  { Move built-in controls off-screen without disabling NextButton so click routing stays active. }
  WizardForm.OuterNotebook.Left := -3000;
  WizardForm.OuterNotebook.Top := -3000;
  WizardForm.Bevel.Left := -3000;
  WizardForm.Bevel.Top := -3000;
  WizardForm.BackButton.Left := -3000;
  WizardForm.BackButton.Top := -3000;
  WizardForm.NextButton.Left := -3000;
  WizardForm.NextButton.Top := -3000;
  WizardForm.CancelButton.Left := -3000;
  WizardForm.CancelButton.Top := -3000;

  CW := ScaleX(540);
  CH := ScaleY(368);
  DrawerH := ScaleY(106);

  WizardForm.ClientWidth := CW;
  WizardForm.ClientHeight := CH;
  WizardForm.Position := poScreenCenter;

  DrawerOpen := False;
  LaunchAfterFinish := True;
  IsUpgradeInstall := DetectExistingInstall(WizardForm.DirEdit.Text);

  { --- 1. Ready Panel (Single-card main view) --- }
  ReadyPanel := TPanel.Create(WizardForm);
  ReadyPanel.Parent := WizardForm;
  ReadyPanel.Left := 0;
  ReadyPanel.Top := 0;
  ReadyPanel.Width := CW;
  ReadyPanel.Height := CH;
  ReadyPanel.BevelOuter := bvNone;
  ReadyPanel.Color := COLOR_BG_WHITE;
  ReadyPanel.ParentBackground := False;

  CreateLogo(ReadyPanel, ScaleY(24), 'hero-logo.bmp');
  CreateCenteredLabel(ReadyPanel, ScaleY(114), ScaleY(34), 'VeyraMod', 18, COLOR_TEXT_DARK, True);
  CreateCenteredLabel(ReadyPanel, ScaleY(148), ScaleY(22), 'v{#AppVersion}', 9, COLOR_TEXT_MUTED, False);

  BadgeW := ScaleX(340);
  BadgeH := ScaleY(28);
  BadgeLeft := (CW - BadgeW) div 2;
  BadgeTop := ScaleY(178);

  UpgradeBadgeBg := TBitmapImage.Create(WizardForm);
  UpgradeBadgeBg.Parent := ReadyPanel;
  UpgradeBadgeBg.Left := BadgeLeft;
  UpgradeBadgeBg.Top := BadgeTop;
  UpgradeBadgeBg.Width := BadgeW;
  UpgradeBadgeBg.Height := BadgeH;
  UpgradeBadgeBg.Stretch := True;
  UpgradeBadgeBg.Bitmap.LoadFromFile(ExpandConstant('{tmp}\badge-upgrade.bmp'));

  UpgradeBadgeLabel := TLabel.Create(WizardForm);
  UpgradeBadgeLabel.Parent := ReadyPanel;
  UpgradeBadgeLabel.AutoSize := False;
  UpgradeBadgeLabel.Transparent := True;
  UpgradeBadgeLabel.Left := BadgeLeft;
  UpgradeBadgeLabel.Top := BadgeTop;
  UpgradeBadgeLabel.Width := BadgeW;
  UpgradeBadgeLabel.Height := BadgeH;
  UpgradeBadgeLabel.Alignment := taCenter;
  UpgradeBadgeLabel.Layout := tlCenter;
  UpgradeBadgeLabel.Font.Name := 'Microsoft YaHei UI';
  UpgradeBadgeLabel.Font.Size := 8;
  UpgradeBadgeLabel.Font.Color := COLOR_TEXT_WARM;
  UpgradeBadgeLabel.Caption := '检测到已安装版本 · 自动保留运行库、四库字幕与个人设置';

  BtnW := ScaleX(224);
  BtnH := ScaleY(48);
  BtnLeft := (CW - BtnW) div 2;
  BtnTop := ScaleY(226);

  PrimaryBtnImg := TBitmapImage.Create(WizardForm);
  PrimaryBtnImg.Parent := ReadyPanel;
  PrimaryBtnImg.Left := BtnLeft;
  PrimaryBtnImg.Top := BtnTop;
  PrimaryBtnImg.Width := BtnW;
  PrimaryBtnImg.Height := BtnH;
  PrimaryBtnImg.Stretch := True;
  PrimaryBtnImg.Cursor := crHand;
  PrimaryBtnImg.Bitmap.LoadFromFile(ExpandConstant('{tmp}\btn-primary.bmp'));
  PrimaryBtnImg.OnClick := @OnInstallButtonClick;

  ActionBtnLabel := TLabel.Create(WizardForm);
  ActionBtnLabel.Parent := ReadyPanel;
  ActionBtnLabel.AutoSize := False;
  ActionBtnLabel.Transparent := True;
  ActionBtnLabel.Left := BtnLeft;
  ActionBtnLabel.Top := BtnTop;
  ActionBtnLabel.Width := BtnW;
  ActionBtnLabel.Height := BtnH - ScaleY(4);
  ActionBtnLabel.Alignment := taCenter;
  ActionBtnLabel.Layout := tlCenter;
  ActionBtnLabel.Cursor := crHand;
  ActionBtnLabel.Font.Name := 'Microsoft YaHei UI';
  ActionBtnLabel.Font.Size := 11;
  ActionBtnLabel.Font.Style := [fsBold];
  ActionBtnLabel.Font.Color := COLOR_BG_WHITE;
  ActionBtnLabel.Caption := '立即安装';
  ActionBtnLabel.OnClick := @OnInstallButtonClick;

  DrawerToggleLabel := CreateCenteredLabel(ReadyPanel, ScaleY(298), ScaleY(24), '自定义安装选项  ∨', 9, COLOR_TEXT_MUTED, False);
  DrawerToggleLabel.Cursor := crHand;
  DrawerToggleLabel.OnClick := @OnDrawerToggleClick;

  PathHintLabel := CreateCenteredLabel(ReadyPanel, ScaleY(324), ScaleY(20), '', 8, COLOR_TEXT_SUBTLE, False);

  { --- 2. Collapsible Custom Options Drawer --- }
  DrawerPanel := TPanel.Create(WizardForm);
  DrawerPanel.Parent := WizardForm;
  DrawerPanel.Left := 0;
  DrawerPanel.Top := CH;
  DrawerPanel.Width := CW;
  DrawerPanel.Height := DrawerH;
  DrawerPanel.BevelOuter := bvNone;
  DrawerPanel.Color := COLOR_BG_DRAWER;
  DrawerPanel.ParentBackground := False;
  DrawerPanel.Visible := False;

  Divider := TPanel.Create(WizardForm);
  Divider.Parent := DrawerPanel;
  Divider.Left := 0;
  Divider.Top := 0;
  Divider.Width := CW;
  Divider.Height := 1;
  Divider.BevelOuter := bvNone;
  Divider.Color := COLOR_DIVIDER;
  Divider.ParentBackground := False;

  PathTitle := TLabel.Create(WizardForm);
  PathTitle.Parent := DrawerPanel;
  PathTitle.Transparent := True;
  PathTitle.Left := ScaleX(34);
  PathTitle.Top := ScaleY(20);
  PathTitle.Font.Name := 'Microsoft YaHei UI';
  PathTitle.Font.Size := 9;
  PathTitle.Font.Color := COLOR_TEXT_DARK;
  PathTitle.Caption := '安装位置';

  PathEdit := TEdit.Create(WizardForm);
  PathEdit.Parent := DrawerPanel;
  PathEdit.Left := ScaleX(100);
  PathEdit.Top := ScaleY(16);
  PathEdit.Width := ScaleX(318);
  PathEdit.Height := ScaleY(30);
  PathEdit.Font.Name := 'Microsoft YaHei UI';
  PathEdit.Font.Size := 9;
  PathEdit.Text := WizardForm.DirEdit.Text;
  PathEdit.OnChange := @OnPathEditChange;

  BrowseBtnImg := TBitmapImage.Create(WizardForm);
  BrowseBtnImg.Parent := DrawerPanel;
  BrowseBtnImg.Left := ScaleX(426);
  BrowseBtnImg.Top := ScaleY(15);
  BrowseBtnImg.Width := ScaleX(82);
  BrowseBtnImg.Height := ScaleY(32);
  BrowseBtnImg.Stretch := True;
  BrowseBtnImg.Cursor := crHand;
  BrowseBtnImg.Bitmap.LoadFromFile(ExpandConstant('{tmp}\btn-secondary.bmp'));
  BrowseBtnImg.OnClick := @OnBrowseClick;

  BrowseLabel := TLabel.Create(WizardForm);
  BrowseLabel.Parent := DrawerPanel;
  BrowseLabel.AutoSize := False;
  BrowseLabel.Transparent := True;
  BrowseLabel.Left := BrowseBtnImg.Left;
  BrowseLabel.Top := BrowseBtnImg.Top;
  BrowseLabel.Width := BrowseBtnImg.Width;
  BrowseLabel.Height := BrowseBtnImg.Height;
  BrowseLabel.Alignment := taCenter;
  BrowseLabel.Layout := tlCenter;
  BrowseLabel.Cursor := crHand;
  BrowseLabel.Font.Name := 'Microsoft YaHei UI';
  BrowseLabel.Font.Size := 9;
  BrowseLabel.Font.Color := COLOR_TEXT_DARK;
  BrowseLabel.Caption := '浏览…';
  BrowseLabel.OnClick := @OnBrowseClick;

  DesktopCheck := TNewCheckBox.Create(WizardForm);
  DesktopCheck.Parent := DrawerPanel;
  DesktopCheck.Left := ScaleX(100);
  DesktopCheck.Top := ScaleY(62);
  DesktopCheck.Width := ScaleX(165);
  DesktopCheck.Height := ScaleY(24);
  DesktopCheck.Font.Name := 'Microsoft YaHei UI';
  DesktopCheck.Font.Size := 9;
  DesktopCheck.Caption := '创建桌面快捷方式';
  if IsUpgradeInstall then
    DesktopCheck.Checked := FileExists(ExpandConstant('{userdesktop}\VeyraMod.lnk'))
  else
    DesktopCheck.Checked := True;

  LaunchCheck := TNewCheckBox.Create(WizardForm);
  LaunchCheck.Parent := DrawerPanel;
  LaunchCheck.Left := ScaleX(282);
  LaunchCheck.Top := ScaleY(62);
  LaunchCheck.Width := ScaleX(210);
  LaunchCheck.Height := ScaleY(24);
  LaunchCheck.Font.Name := 'Microsoft YaHei UI';
  LaunchCheck.Font.Size := 9;
  LaunchCheck.Caption := '安装完成后启动 VeyraMod';
  LaunchCheck.Checked := True;

  { --- 3. Installing Progress Panel --- }
  InstallPanel := TPanel.Create(WizardForm);
  InstallPanel.Parent := WizardForm;
  InstallPanel.Left := 0;
  InstallPanel.Top := 0;
  InstallPanel.Width := CW;
  InstallPanel.Height := CH;
  InstallPanel.BevelOuter := bvNone;
  InstallPanel.Color := COLOR_BG_WHITE;
  InstallPanel.ParentBackground := False;
  InstallPanel.Visible := False;

  CreateLogo(InstallPanel, ScaleY(46), 'hero-logo.bmp');
  InstallTitleLabel := CreateCenteredLabel(InstallPanel, ScaleY(144), ScaleY(32), '正在安装 VeyraMod…', 15, COLOR_TEXT_DARK, True);
  InstallStatusLabel := CreateCenteredLabel(InstallPanel, ScaleY(180), ScaleY(22), '正在准备文件…', 9, COLOR_TEXT_MUTED, False);

  TrackW := ScaleX(380);
  TrackH := ScaleY(8);
  TrackLeft := (CW - TrackW) div 2;
  TrackTop := ScaleY(232);
  ProgressMaxWidth := TrackW;

  TrackImg := TBitmapImage.Create(WizardForm);
  TrackImg.Parent := InstallPanel;
  TrackImg.Left := TrackLeft;
  TrackImg.Top := TrackTop;
  TrackImg.Width := TrackW;
  TrackImg.Height := TrackH;
  TrackImg.Stretch := True;
  TrackImg.Bitmap.LoadFromFile(ExpandConstant('{tmp}\progress-track.bmp'));

  ProgressFillImg := TBitmapImage.Create(WizardForm);
  ProgressFillImg.Parent := InstallPanel;
  ProgressFillImg.Left := TrackLeft;
  ProgressFillImg.Top := TrackTop;
  ProgressFillImg.Width := 0;
  ProgressFillImg.Height := TrackH;
  ProgressFillImg.Stretch := True;
  ProgressFillImg.Bitmap.LoadFromFile(ExpandConstant('{tmp}\progress-fill.bmp'));

  ProgressPercentLabel := CreateCenteredLabel(InstallPanel, ScaleY(254), ScaleY(22), '0%', 9, COLOR_ACCENT, True);

  { --- 4. Finish Panel --- }
  FinishPanel := TPanel.Create(WizardForm);
  FinishPanel.Parent := WizardForm;
  FinishPanel.Left := 0;
  FinishPanel.Top := 0;
  FinishPanel.Width := CW;
  FinishPanel.Height := CH;
  FinishPanel.BevelOuter := bvNone;
  FinishPanel.Color := COLOR_BG_WHITE;
  FinishPanel.ParentBackground := False;
  FinishPanel.Visible := False;

  CreateLogo(FinishPanel, ScaleY(36), 'hero-logo.bmp');
  FinishTitleLabel := CreateCenteredLabel(FinishPanel, ScaleY(134), ScaleY(34), '安装完成', 17, COLOR_TEXT_DARK, True);
  FinishSubLabel := CreateCenteredLabel(FinishPanel, ScaleY(172), ScaleY(24), 'VeyraMod v{#AppVersion} 已准备就绪', 9, COLOR_TEXT_MUTED, False);

  FinishBtnImg := TBitmapImage.Create(WizardForm);
  FinishBtnImg.Parent := FinishPanel;
  FinishBtnImg.Left := BtnLeft;
  FinishBtnImg.Top := ScaleY(226);
  FinishBtnImg.Width := BtnW;
  FinishBtnImg.Height := BtnH;
  FinishBtnImg.Stretch := True;
  FinishBtnImg.Cursor := crHand;
  FinishBtnImg.Bitmap.LoadFromFile(ExpandConstant('{tmp}\btn-primary.bmp'));
  FinishBtnImg.OnClick := @OnFinishLaunchClick;

  FinishBtnLabel := TLabel.Create(WizardForm);
  FinishBtnLabel.Parent := FinishPanel;
  FinishBtnLabel.AutoSize := False;
  FinishBtnLabel.Transparent := True;
  FinishBtnLabel.Left := BtnLeft;
  FinishBtnLabel.Top := ScaleY(226);
  FinishBtnLabel.Width := BtnW;
  FinishBtnLabel.Height := BtnH - ScaleY(4);
  FinishBtnLabel.Alignment := taCenter;
  FinishBtnLabel.Layout := tlCenter;
  FinishBtnLabel.Cursor := crHand;
  FinishBtnLabel.Font.Name := 'Microsoft YaHei UI';
  FinishBtnLabel.Font.Size := 11;
  FinishBtnLabel.Font.Style := [fsBold];
  FinishBtnLabel.Font.Color := COLOR_BG_WHITE;
  FinishBtnLabel.Caption := '立即启动 VeyraMod';
  FinishBtnLabel.OnClick := @OnFinishLaunchClick;

  FinishCloseLabel := CreateCenteredLabel(FinishPanel, ScaleY(298), ScaleY(24), '完成并关闭', 9, COLOR_TEXT_MUTED, False);
  FinishCloseLabel.Cursor := crHand;
  FinishCloseLabel.OnClick := @OnFinishCloseClick;

  RefreshReadyState;
end;

function ShouldSkipPage(PageID: Integer): Boolean;
begin
  Result := False;
  if WizardSilent then Exit;
  if (PageID = wpSelectDir) or (PageID = wpSelectTasks) or (PageID = wpReady) then
    Result := True;
end;

procedure CurPageChanged(CurPageID: Integer);
begin
  if WizardSilent then Exit;
  if ReadyPanel = nil then Exit;

  ReadyPanel.Visible := (CurPageID = wpWelcome);
  InstallPanel.Visible := (CurPageID = wpInstalling);
  FinishPanel.Visible := (CurPageID = wpFinished);

  if CurPageID = wpWelcome then
  begin
    RefreshReadyState;
  end
  else if CurPageID = wpInstalling then
  begin
    if IsUpgradeInstall then
    begin
      InstallTitleLabel.Caption := '正在升级 VeyraMod…';
      InstallStatusLabel.Caption := '正在替换主程序与着色器，自动保留运行库与字幕库';
    end
    else
    begin
      InstallTitleLabel.Caption := '正在安装 VeyraMod…';
      InstallStatusLabel.Caption := '正在写入程序文件与着色器组件';
    end;
    if ProgressFillImg <> nil then ProgressFillImg.Width := ScaleX(6);
    if ProgressPercentLabel <> nil then ProgressPercentLabel.Caption := '0%';
  end
  else if CurPageID = wpFinished then
  begin
    if LaunchCheck <> nil then
      LaunchAfterFinish := LaunchCheck.Checked;
    if IsUpgradeInstall then
    begin
      FinishTitleLabel.Caption := '升级完成';
      FinishSubLabel.Caption := '已更新至 v{#AppVersion} · 运行库、四库字幕与个人设置均已保留';
    end
    else
    begin
      FinishTitleLabel.Caption := '安装完成';
      FinishSubLabel.Caption := 'VeyraMod v{#AppVersion} 已准备就绪';
    end;
  end;
end;

procedure CurInstallProgressChanged(CurProgress, MaxProgress: Integer);
var
  Pct: Integer;
  W: Integer;
begin
  if WizardSilent or (ProgressFillImg = nil) or (MaxProgress <= 0) then Exit;
  Pct := Trunc((Extended(CurProgress) / Extended(MaxProgress)) * 100.0);
  if Pct < 0 then Pct := 0;
  if Pct > 100 then Pct := 100;
  W := (ProgressMaxWidth * Pct) div 100;
  if (Pct > 0) and (W < ScaleX(8)) then W := ScaleX(8);
  ProgressFillImg.Width := W;
  ProgressPercentLabel.Caption := IntToStr(Pct) + '%';
end;
