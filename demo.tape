Output assets/demo.gif
Set Shell bash
Set Theme "Catppuccin Mocha"
Set FontFamily "DejaVu Sans Mono"
Set FontSize 19
Set Width 1100
Set Height 510
Set Padding 24
Set Framerate 16
Set TypingSpeed 35ms
Env PS1 "$ "
Env TERM "xterm-256color"
Hide
Type "unset NO_COLOR; export CLICOLOR_FORCE=1"
Enter
Type "clear"
Enter
Show
Sleep 400ms
Type "dotnet bin/Release/net8.0/Offshore.dll --demo"
Enter
Sleep 5s
