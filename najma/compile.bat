@echo off
echo === Compilation Najma Chat ===
if exist bin rmdir /s /q bin
mkdir bin
javac -cp "lib/*" -d bin src/UI/NajmaTheme.java src/BD/Database.java src/UTILS/Hashage.java src/SOUNDS/WavPlayer.java src/SERVER/ChatServer.java src/UI/LoginFrame.java src/UI/RegisterFrame.java src/UI/Home.java src/UI/ChatClient.java src/UI/ChatGroupClient.java src/UI/CreateGroupFrame.java
if %errorlevel%==0 (
    echo === Compilation reussie ! Lancement... ===
    java -cp "bin;lib/*" UI.LoginFrame
) else (
    echo === Erreur de compilation ===
    pause
)
