@echo off
setlocal
cd /d "%~dp0"
set "sdkLink=%TEMP%\fikri8flutter"
if not exist "%sdkLink%\bin\flutter.bat" (
  if exist "D:\Program Files\flutter\bin\flutter.bat" mklink /J "%sdkLink%" "D:\Program Files\flutter"
)
set "flutterTool=flutter.bat"
if exist "%sdkLink%\bin\flutter.bat" set "flutterTool=%sdkLink%\bin\flutter.bat"
call "%flutterTool%" run -d chrome --web-port=8188 "--web-browser-flag=--user-data-dir=%TEMP%/fikriChrome8188" --web-browser-flag=--no-first-run
if errorlevel 1 pause
