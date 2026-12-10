[Setup]
OutputBaseFilename=setup
ArchitecturesInstallIn64BitMode=x64compatible
AppName=Studentai
AppVersion=3.0
DefaultDirName={autopf}\VU\Emilija-Litvinavičiūtė
DefaultGroupName=VU\Emilija-Litvinavičiūtė
OutputDir=.
Compression=lzma
SolidCompression=yes
PrivilegesRequired=admin

[Files]
Source: "C:\Users\Vartotojas\Desktop\VU\II kursas ( I semestras )\Objektinis programavimas\V3.0\build\studentai.exe"; DestDir: "{app}"; Flags: ignoreversion

[Icons]
Name: "{group}\Studentai"; Filename: "{app}\studentai.exe"; WorkingDir: "C:\StudentaiDuomenys"
Name: "{autodesktop}\Studentai"; Filename: "{app}\studentai.exe"; WorkingDir: "C:\StudentaiDuomenys"; Tasks: desktopicon

[Tasks]
Name: "desktopicon"; Description: "Sukurti nuoroda darbalaukyje"; GroupDescription: "Papildomos nuorodos:"

[Registry]
Root: HKLM; Subkey: "SOFTWARE\Microsoft\Windows NT\CurrentVersion\AppCompatFlags\Layers"; ValueType: string; ValueName: "{app}\studentai.exe"; ValueData: "~ RUNASADMIN"; Flags: uninsdeletevalue