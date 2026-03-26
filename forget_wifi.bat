@echo off
setlocal enabledelayedexpansion

:: ---------------------------------------------------------
:: Script: Forget Wi-Fi Networks
:: Description: Automatically removes saved Wi-Fi profiles.
:: Author: Manus AI
:: ---------------------------------------------------------

:MENU
echo ==========================================
echo       Wi-Fi Profile Management Tool
echo ==========================================
echo 1. List all saved Wi-Fi profiles
echo 2. Forget a SPECIFIC Wi-Fi network
echo 3. Forget ALL saved Wi-Fi networks
echo 4. Exit
echo ==========================================
set /p choice="Enter your choice (1-4): "

if "%choice%"=="1" goto LIST_PROFILES
if "%choice%"=="2" goto FORGET_SPECIFIC
if "%choice%"=="3" goto FORGET_ALL
if "%choice%"=="4" exit
goto MENU

:LIST_PROFILES
echo.
echo Saved Wi-Fi Profiles:
netsh wlan show profiles
echo.
pause
goto MENU

:FORGET_SPECIFIC
echo.
set /p ssid="Enter the name (SSID) of the network to forget: "
netsh wlan delete profile name="%ssid%"
if %errorlevel% equ 0 (
    echo Successfully forgotten: %ssid%
) else (
    echo Failed to find or delete profile: %ssid%
)
pause
goto MENU

:FORGET_ALL
echo.
set /p confirm="Are you sure you want to delete ALL saved Wi-Fi profiles? (Y/N): "
if /i "%confirm%" neq "Y" (
    echo Operation cancelled.
    pause
    goto MENU
)

echo Deleting all profiles...
for /f "tokens=2* delims=:" %%a in ('netsh wlan show profiles ^| findstr /c:"All User Profile"') do (
    set "profile=%%b"
    set "profile=!profile:~1!"
    echo Deleting: "!profile!"
    netsh wlan delete profile name="!profile!"
)
echo.
echo All profiles have been processed.
pause
goto MENU
