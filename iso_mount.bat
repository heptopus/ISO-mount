@echo off
chcp 65001 >nul
REM === Монтування ISO-образу як віртуального диска ===

if "%~1"=="" (
    echo Перетягніть ISO-файл на цей скрипт або вкажіть шлях як аргумент.
    echo Приклад: iso_mount.bat image.iso
    pause
    exit /b 1
)

if not exist "%~f1" (
    echo Файл не знайдено: %~f1
    pause
    exit /b 1
)

echo Монтую: %~f1
set "ISO_PATH=%~f1"
powershell -NoProfile -Command "try { $img = Mount-DiskImage -ImagePath $env:ISO_PATH -PassThru -ErrorAction Stop; $drive = ($img | Get-Volume).DriveLetter; Write-Host ('Готово. Диск підключено як: ' + $drive + ':') -ForegroundColor Green } catch { Write-Host ('Помилка: ' + $_.Exception.Message) -ForegroundColor Red; exit 1 }"

pause