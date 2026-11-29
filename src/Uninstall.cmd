@echo off
"%SystemRoot%\System32\chcp.com" 65001 >nul 2>&1
echo === Spotify Spicetify Guard uninstaller ===
set "PS=%SystemRoot%\Sysnative\WindowsPowerShell\v1.0\powershell.exe"
if not exist "%PS%" set "PS=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if not exist "%PS%" (
    echo ERROR: powershell.exe was not found. Cannot continue.
    cd /d "%TEMP%" >nul 2>&1
    pause >nul
    exit /b 1
)
"%PS%" -NoProfile -ExecutionPolicy Bypass -File "%~dp0uninstall.ps1"
set "PSERR=%ERRORLEVEL%"
cd /d "%TEMP%" >nul 2>&1
echo.
echo === PowerShell exit code: %PSERR% ===
echo.
echo === Uninstall finished. You can now delete this folder. ===
echo.
echo Press any key to close this window...
pause >nul
