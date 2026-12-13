@echo off
title CoRide - Firebase deploy
cd /d "%~dp0"
where node >/dev/null 2>nul
if errorlevel 1 (
  echo.
  echo Node.js bulunamadi. https://nodejs.org adresinden LTS surumunu kurun, sonra bu dosyayi tekrar calistirin.
  start https://nodejs.org/en/download
  pause
  exit /b
)
echo [1/2] Google hesabi ile giris (tarayicida izin verin)...
call npx --yes firebase-tools login
echo.
echo [2/2] Site ve guvenlik kurallari yukleniyor...
call npx --yes firebase-tools deploy --project coride-isik
echo.
echo Bitti: https://coride-isik.web.app
pause
