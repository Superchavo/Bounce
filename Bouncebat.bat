@echo off
title BOUNCE ALL THE THINGS!!!
color 0a

:: Hide main window
if "%1"=="hide" goto start
start /min cmd /c "%~0" hide
exit

:start
:: Launch multiple instances for different bouncing effects
start /min cmd /c "%~0" bouncewindows
start /min cmd /c "%~0" bouncedesktop
start /min cmd /c "%~0" bouncecursor
goto main

:bouncewindows
:: Make windows bounce
:bounceloop1
for /l %%i in (1,1,5) do (
    powershell -command "$h=Get-Process | Where {$_.MainWindowTitle -ne ''} | Select -First 1; $h=$h.MainWindowHandle; Add-Type -AssemblyName System.Windows.Forms; [System.Windows.Forms.SendKeys]::SendWait('%{SPACE}')" >nul 2>&1
    ping -n 1 127.0.0.1 >nul
)
goto bounceloop1

:bouncedesktop
:: Bounce desktop
:bounceloop2
powershell -command "$shell = New-Object -ComObject Shell.Application; $shell.ToggleDesktop()" >nul 2>&1
ping -n 1 127.0.0.1 >nul
powershell -command "$shell = New-Object -ComObject Shell.Application; $shell.ToggleDesktop()" >nul 2>&1
goto bounceloop2

:bouncecursor
:: Bounce cursor
:bounceloop3
powershell -command "Add-Type @' using System; using System.Runtime.InteropServices; public class M { [DllImport(\"user32.dll\")] public static extern bool SetCursorPos(int x,int y); } '@; $r=Get-Random; [M]::SetCursorPos($r%%1000, $r%%700)" >nul 2>&1
goto bounceloop3

:main
:: Main visual chaos
:mainloop
cls
mode con cols=%random:~-2% lines=%random:~-2% 2>nul
color %random:~-2% 2>nul

:: Display bouncing message
echo.
echo.
echo.
echo                     ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒
echo                     ▒  EVERYTHING BOUNCES!  ▒
echo                     ▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒▒
echo.
echo.
echo.
echo                      MENUS BOUNCE! WINDOWS BOUNCE!
echo                       DESKTOP BOUNCES! CURSOR BOUNCES!
echo.
echo.
echo                    ╔╦╦╦╦╦╦╦╦╦╦╦╦╦╦╦╦╦╦╦╦╦╦╦╗
echo                    ║ B O U N C E  A L L  ║
echo                    ║ T H E  T H I N G S ! ║
echo                    ╚╩╩╩╩╩╩╩╩╩╩╩╩╩╩╩╩╩╩╩╩╩╩╩╝
echo.

:: Try to bounce system menus
if %random% lss 5000 (
    powershell -command "$wshell=New-Object -ComObject wscript.shell; $wshell.SendKeys('{F10}')" >nul 2>&1
    ping -n 1 127.0.0.1 >nul
    powershell -command "$wshell=New-Object -ComObject wscript.shell; $wshell.SendKeys('{ESC}')" >nul 2>&1
)

:: Bounce volume (makes everything sound like it's bouncing)
if %random% lss 3000 (
    set /a vol=%random% %% 100
    powershell -command "$wshell=New-Object -ComObject wscript.shell; $wshell.SendKeys([char]174)" >nul 2>&1
)

:: Bounce taskbar
if %random% lss 2000 (
    powershell -command "$wshell=New-Object -ComObject wscript.shell; $wshell.SendKeys('^{ESC}')" >nul 2>&1
    ping -n 1 127.0.0.1 >nul
    powershell -command "$wshell=New-Object -ComObject wscript.shell; $wshell.SendKeys('{ESC}')" >nul 2>&1
)

goto mainloop