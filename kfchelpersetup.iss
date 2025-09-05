; 脚本由 Inno Setup 脚本向导生成！
; 有关创建 Inno Setup 脚本文件的详细资料请查阅帮助文档！

#define MyAppName "KFC Helper"
#define MyAppVersion "1.0"
#define MyAppPublisher "Rain-0x01"
#define MyAppURL "http://localhost/kfchelper"
#define MyAppExeName "simple_app.exe" ; 如果你的主exe文件不是这个名字，请修改这里
#define MyAppBuildDir "build\simple_app.dist"
[Setup]
; 注: AppId 是应用程序的唯一标识符。不要在其他安装程序中使用相同的 AppId。
; (生成新的 GUID，点击 工具|在 IDE 中生成 GUID。)
AppId={{52F68147-1145-142E-B66D-0918F714F738}
AppName={#MyAppName}
AppVersion={#MyAppVersion}
AppVerName={#MyAppName} {#MyAppVersion}
AppPublisher={#MyAppPublisher}
AppPublisherURL={#MyAppURL}
AppSupportURL={#MyAppURL}
AppUpdatesURL={#MyAppURL}
ArchitecturesAllowed=x64compatible
; "ArchitecturesInstallIn64BitMode=x64compatible" requests that the
; install be done in "64-bit mode" on x64 or Windows 11 on Arm,
; meaning it should use the native 64-bit Program Files directory and
; the 64-bit view of the registry.
ArchitecturesInstallIn64BitMode=x64compatible
; 为所有用户安装，需要管理员权限
PrivilegesRequired=admin
; 安装目录默认在所有用户的Program Files下
DefaultDirName={commonpf}\{#MyAppName}
; 禁止选择“是否创建开始菜单目录”的页面，直接创建
DisableProgramGroupPage=yes
; 移除以下行注释以在安装过程中压缩文件
; Compression=lzma
; SolidCompression=yes
; 输出文件名
OutputBaseFilename=KFC_Helper_Setup
; 安装程序图标（可选，如果你有ico文件的话）
; SetupIconFile=path\to\your\icon.ico

[Languages]
Name: "english"; MessagesFile: "compiler:Default.isl"
Name: "chinesesimplified"; MessagesFile: "compiler:Languages\ChineseSimplified.isl"

[Tasks]
; 创建桌面图标的可选任务，默认不勾选
Name: "desktopicon"; Description: "{cm:CreateDesktopIcon}"; GroupDescription: "{cm:AdditionalIcons}"; Flags: unchecked

[Files]
; 这是最关键的部分：将Nuitka生成的整个dist文件夹都打包进去
; 请确保 Source 路径正确指向你编译好的文件夹！
Source: "{#MyAppBuildDir}\*"; DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs
; 注意: 不要在任何共享系统文件上使用“Flags: ignoreversion”

[Icons]
; 创建开始菜单快捷方式
Name: "{commonprograms}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"
; 创建桌面快捷方式 (仅当用户在上面的任务中勾选时才会创建)
Name: "{commondesktop}\{#MyAppName}"; Filename: "{app}\{#MyAppExeName}"; Tasks: desktopicon

[Run]
; 安装完成后，可选是否运行程序
Filename: "{app}\{#MyAppExeName}"; Description: "{cm:LaunchProgram,{#StringChange(MyAppName, '&', '&&')}}"; Flags: nowait postinstall skipifsilent