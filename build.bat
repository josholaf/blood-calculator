@echo off
cd /d "%~dp0"
blood pkg lock || goto :fail
blood build -o Calculator.exe || goto :fail
echo Done. Opening Calculator...
start "" Calculator.exe
pause
exit /b 0
:fail
echo Build failed. Copy the text above and send it to Claude.
pause
