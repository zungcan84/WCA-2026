@echo off
chcp 65001 >nul
title WCA 2026 - local server

where node >nul 2>nul
if errorlevel 1 (
  echo [!] Chua cai Node.js. Tai ban LTS tai https://nodejs.org roi chay lai file nay.
  pause
  exit /b 1
)

cd /d "%~dp0warmup"

rem Lan dau: cai lai thu vien cho dung Windows
if not exist "node_modules\.win-ok" (
  echo Dang cai thu vien lan dau, doi chut...
  if exist node_modules rmdir /s /q node_modules
  call npm install
  if errorlevel 1 (
    echo [!] npm install loi.
    pause
    exit /b 1
  )
  echo ok> "node_modules\.win-ok"
)

rem Build JS mot lan, va mo cua so tu build lai CSS khi sua SCSS
call npm run build-js
start "WCA - watch SCSS" cmd /k "cd /d "%~dp0warmup" && npm run watch-css"

rem Chay web server o thu muc goc du an va mo trinh duyet
cd /d "%~dp0"
echo.
echo Dang chay: http://localhost:5500/warmup/home.html
echo Coming soon: http://localhost:5500/coming-soon/index.html
echo Dong cua so nay de tat server. Trinh duyet se tu mo khi server san sang.
echo.
npx --yes http-server -p 5500 -c-1 -o /warmup/home.html
echo.
echo [!] Server da dung hoac bi loi. Chup man hinh cua so nay gui lai nhe.
pause
