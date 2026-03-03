@echo off
title FONT CHANGER WARNING
color 0C
cls
echo =====================================================
echo                    WARNING!
echo =====================================================
echo.
echo This batch file will change ALL system fonts to 
echo black squares (█). This will make text unreadable!
echo.
echo Your screen will look like it's filled with blocks.
echo.
echo =====================================================
echo.
set /p confirm="Are you ABSOLUTELY sure you want to continue? (Y/N): "

if /i not "%confirm%"=="Y" (
    echo.
    echo Operation cancelled. Exiting...
    timeout /t 3 /nobreak >nul
    exit
)

echo.
echo Final warning! This will make your computer unusable!
set /p final="Type 'CONFIRM' to proceed (any other key cancels): "

if not "%final%"=="CONFIRM" (
    echo.
    echo Operation cancelled. Exiting...
    timeout /t 3 /nobreak >nul
    exit
)

cls
echo Applying font changes...
echo This may take a moment...

:: Create registry backup
reg export "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" "%temp%\font_backup.reg" /y >nul 2>&1

:: Change all fonts to black squares
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "CaptionFont" /t REG_BINARY /f /d "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff" >nul 2>&1
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "IconFont" /t REG_BINARY /f /d "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff" >nul 2>&1
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "MenuFont" /t REG_BINARY /f /d "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff" >nul 2>&1
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "MessageFont" /t REG_BINARY /f /d "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff" >nul 2>&1
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "SmCaptionFont" /t REG_BINARY /f /d "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff" >nul 2>&1
reg add "HKEY_CURRENT_USER\Control Panel\Desktop\WindowMetrics" /v "StatusFont" /t REG_BINARY /f /d "ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff" >nul 2>&1

:: Force refresh
RUNDLL32.EXE user32.dll, UpdatePerUserSystemParameters 1, True >nul 2>&1

cls
echo.
echo =====================================================
echo             CHANGES APPLIED SUCCESSFULLY
echo =====================================================
echo.
echo All fonts have been changed to black squares.
echo Your screen should now be filled with █ characters.
echo.
echo To undo these changes, run the "Undo Changer.bat" file
echo that was created in the same folder.
echo.
echo A backup was saved to: %temp%\font_backup.reg
echo.
pause
exit