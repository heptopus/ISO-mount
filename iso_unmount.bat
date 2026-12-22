@echo off
chcp 65001 >nul
REM === Розмонтування ISO-образу ===

if "%~1"=="" (
    echo Перетягніть ISO-файл на цей скрипт або вкажіть шлях як аргумент.
    echo Приклад: iso_unmount.bat image.iso
    pause
    exit /b 1
)

if not exist "%~f1" (
    echo Файл не знайдено: %~f1
    pause
    exit /b 1
)

echo Розмонтую: %~f1
set "ISO_PATH=%~f1"
powershell -NoProfile -Command "try { Dismount-DiskImage -ImagePath $env:ISO_PATH -ErrorAction Stop | Out-Null; Write-Host 'Готово. Образ розмонтовано.' -ForegroundColor Green } catch { Write-Host ('Помилка: ' + $_.Exception.Message) -ForegroundColor Red; exit 1 }"

pause