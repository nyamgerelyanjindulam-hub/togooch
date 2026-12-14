@echo off
chcp 65001 >nul
cd /d "%~dp0"
set "PATH=%PATH%;C:\Program Files\Git\cmd;C:\Program Files\nodejs"
title Тогооч сайт шинэчлэх
echo ==================================================
echo    ТОГООЧ САЙТ ШИНЭЧЛЭХ
echo    nyamgerelyanjindulam-hub.github.io/togooch
echo ==================================================
echo.
echo [1/2] files хавтасны жагсаалтыг шинэчилж байна...
node update-files.js
if errorlevel 1 goto :err
echo.
echo [2/2] GitHub руу хадгалж байна...
git remote set-url origin https://nyamgerelyanjindulam-hub@github.com/nyamgerelyanjindulam-hub/togooch.git
git add -A
git commit -q -m "Сайт шинэчлэв (%date% %time%)" >nul 2>&1
git push origin HEAD
if errorlevel 1 goto :err
echo.
echo ==================================================
echo    БОЛЛОО! 1-2 минутын дараа сайт шинэчлэгдэнэ.
echo    Дараа нь сайт дээр админаар нэвтэрч:
echo    Хичээлүүд - "Сайт дээрх файлаас" - Импортлох
echo ==================================================
pause
exit /b 0

:err
echo.
echo ==================================================
echo    АЛДАА ГАРЛАА. Энэ цонхны зургийг Claude-д явуулна уу.
echo ==================================================
pause
exit /b 1
