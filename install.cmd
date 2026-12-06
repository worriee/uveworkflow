@echo off
setlocal
set "SCRIPT=%~dp0install.sh"
set "SCRIPT=%SCRIPT:\=/%"
set "BASH="

if exist "%ProgramFiles%\Git\bin\bash.exe" set "BASH=%ProgramFiles%\Git\bin\bash.exe"
if not defined BASH if exist "%ProgramFiles(x86)%\Git\bin\bash.exe" set "BASH=%ProgramFiles(x86)%\Git\bin\bash.exe"
if not defined BASH if exist "%LOCALAPPDATA%\Programs\Git\bin\bash.exe" set "BASH=%LOCALAPPDATA%\Programs\Git\bin\bash.exe"

if not defined BASH (
  echo Git Bash not found.
  echo Install Git for Windows: https://git-scm.com/download/win
  pause
  exit /b 1
)

"%BASH%" "%SCRIPT%"
set "CODE=%ERRORLEVEL%"
echo.
if not "%CODE%"=="0" echo Installer exited with code %CODE%.
pause
exit /b %CODE%
