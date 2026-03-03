@echo off
title FONT RESTORE TOOL
color 0A
cls
echo =====================================================
echo                 RESTORE FONTS
echo =====================================================
echo.
echo This batch file will restore your fonts to normal.
echo.
echo =====================================================
echo.
set /p confirm="Do you want to restore your fonts? (Y/N): "

if /i not "%confirm%"=="Y" (
    echo.
    echo Operation cancelled. Exiting...
    timeout /t 3 /nobreak >nul
    exit
)

:: Check if backup exists
if exist "%temp%\font_backup.reg" (
    echo.
    echo Found backup file. Restoring...
    reg import "%temp%\font_backup.reg" >nul 2>&1
) else (
    echo.
    echo No backup file found! Attempting default restore...
    
    :: Delete the font registry entries to force defaults
    reg delete "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "CaptionFont" /f >nul 2>&1
    reg delete "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "IconFont" /f >nul 2>&1
    reg delete "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "MenuFont" /f >nul 2>&1
    reg delete "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "MessageFont" /f >nul 2>&1
    reg delete "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "SmCaptionFont" /f >nul 2>&1
    reg delete "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "StatusFont" /f >nul 2>&1
)

:: Force refresh
RUNDLL32.EXE user32.dll, UpdatePerUserSystemParameters 1, True >nul 2>&1

cls
echo.
echo =====================================================
echo             FONTS RESTORED SUCCESSFULLY
echo =====================================================
echo.
echo Your fonts have been restored to normal.
echo You may need to restart your computer for all
echo changes to take effect.
echo.
pause
exit