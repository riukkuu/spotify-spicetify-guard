@echo off
"%SystemRoot%\System32\chcp.com" 65001 >nul 2>&1
echo === Spotify Spicetify Guard installer ===
set "PS=%SystemRoot%\Sysnative\WindowsPowerShell\v1.0\powershell.exe"
if not exist "%PS%" set "PS=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"
if not exist "%PS%" (
    echo ERROR: powershell.exe was not found. Cannot continue.
    cd /d "%TEMP%" >nul 2>&1
    pause >nul
    exit /b 1
)
"%PS%" -NoProfile -ExecutionPolicy Bypass -File "%~dp0install.ps1"
set "PSERR=%ERRORLEVEL%"
cd /d "%TEMP%" >nul 2>&1
echo.
echo === PowerShell exit code: %PSERR% ===
echo.
if exist "%LOCALAPPDATA%\SpotifyAdBlock\install-complete.txt" (
    echo === INSTALL COMPLETE MARKER EXISTS ===
) else (
    echo === NO COMPLETE MARKER - SEE install-progress.log ===
)
if exist "%LOCALAPPDATA%\SpotifyAdBlock\install-progress.log" (
    echo.
    echo === install-progress.log ===
    type "%LOCALAPPDATA%\SpotifyAdBlock\install-progress.log"
)
echo.
echo Press any key to close this window...
pause >nul
