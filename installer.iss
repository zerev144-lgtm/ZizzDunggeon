[Setup]
AppName=Fizz Dungeon
AppVersion=1.0
DefaultDirName={autopf}\Fizz Dungeon
DefaultGroupName=Fizz Dungeon
OutputBaseFilename=FizzDungeon-Setup
Compression=lzma
SolidCompression=yes
OutputDir=installer

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl"

[Files]
Source: "export\*"; DestDir: "{app}"; Flags: recursesubdirs ignoreversion

[Icons]
Name: "{group}\Fizz Dungeon"; Filename: "{app}\FizzDungeon.exe"
Name: "{autodesktop}\Fizz Dungeon"; Filename: "{app}\FizzDungeon.exe"

[Run]
Filename: "{app}\FizzDungeon.exe"; Description: "Запустить Fizz Dungeon"; Flags: nowait postinstall skipifsilent
