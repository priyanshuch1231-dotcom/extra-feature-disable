@echo off
title Disable Extra Windows Features - Safe Version
color 0B

:: --- Require admin
net session >nul 2>&1 || (echo ❌ Run this file as Administrator & pause & exit)

echo ===============================================
echo ⚙️  DISABLING EXTRA WINDOWS FEATURES
echo ===============================================
timeout /t 1 >nul

:: --- Disable optional features safely
echo Turning off unused Windows optional components...
DISM /Online /Disable-Feature /FeatureName:FaxServicesClientPackage /NoRestart >nul 2>&1
DISM /Online /Disable-Feature /FeatureName:Printing-XPSServices-Features /NoRestart >nul 2>&1
DISM /Online /Disable-Feature /FeatureName:WorkFolders-Client /NoRestart >nul 2>&1
DISM /Online /Disable-Feature /FeatureName:MediaPlayback /NoRestart >nul 2>&1
DISM /Online /Disable-Feature /FeatureName:TabletPCOC /NoRestart >nul 2>&1
DISM /Online /Disable-Feature /FeatureName:SimpleTCP /NoRestart >nul 2>&1
DISM /Online /Disable-Feature /FeatureName:MSRDC-Infrastructure /NoRestart >nul 2>&1
DISM /Online /Disable-Feature /FeatureName:WindowsMediaPlayer /NoRestart >nul 2>&1

:: --- Turn off Cortana, tips, etc.
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-310093Enabled /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338387Enabled /t REG_DWORD /d 0 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\ContentDeliveryManager" /v SubscribedContent-338388Enabled /t REG_DWORD /d 0 /f >nul
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v AllowCortana /t REG_DWORD /d 0 /f >nul

:: --- Disable Action Center & tips
reg add "HKCU\Software\Policies\Microsoft\Windows\Explorer" /v DisableNotificationCenter /t REG_DWORD /d 1 /f >nul
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\PushNotifications" /v ToastEnabled /t REG_DWORD /d 0 /f >nul

:: --- Disable remote assistance & remote registry
sc stop RemoteRegistry >nul 2>&1
sc config RemoteRegistry start= disabled >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Control\Remote Assistance" /v fAllowToGetHelp /t REG_DWORD /d 0 /f >nul

echo.
echo ===============================================
echo ✅ Extra features and background components disabled
echo 🧠 Cortana, Tips, and Media extras turned off
echo 🚀 Clean, lightweight system ready for gaming
echo ===============================================
pause
exit
