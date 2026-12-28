@echo off
setlocal
cd /d "%~dp0"
chcp 65001 >nul

set MSG=%*
if "%MSG%"=="" set MSG=Auto update %date%

git add -A
git commit -m "%MSG%" 2>nul
git push

echo.
echo ===== Push finished =====
pause
