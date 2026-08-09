@echo off
setlocal

cd /d "%~dp0"

echo.
echo [1/2] Packaging extension...
call npx --yes @vscode/vsce package --allow-missing-repository
if errorlevel 1 (
    echo.
    echo ERROR: Packaging failed.
    pause
    exit /b 1
)

set "VSIX=%~dp0zisia13-themes-0.0.13.vsix"
if not exist "%VSIX%" (
    echo.
    echo ERROR: VSIX not found: %VSIX%
    pause
    exit /b 1
)

echo.
echo [2/2] Installing extension...
set "INSTALLED=0"

where cursor >nul 2>&1
if not errorlevel 1 (
    echo   - Cursor
    call cursor --install-extension "%VSIX%" --force
    if not errorlevel 1 set "INSTALLED=1"
)

where code >nul 2>&1
if not errorlevel 1 (
    echo   - VS Code
    call code --install-extension "%VSIX%" --force
    if not errorlevel 1 set "INSTALLED=1"
)

if "%INSTALLED%"=="0" (
    echo.
    echo ERROR: Neither "cursor" nor "code" CLI found in PATH.
    pause
    exit /b 1
)

echo.
echo Done. Reload the editor: Ctrl+Shift+P -^> Developer: Reload Window
echo.
pause
