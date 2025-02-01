@echo off
goto :ask
:cancel
echo Uninstallation cancelled, all files remain intact.
pause
exit
:ask
set /p c="This will close PowerToys and remove all versions of EverythingPowerToys, are you sure? (Y/n)"
if /I "%c%" EQU "N" goto :cancel
echo Shutting down PowerToys...
taskkill /f /im powertoys.exe 2>nul
timeout /t 1 >nul
echo.
C:
cd "%localappdata%\Microsoft\PowerToys\PowerToys Run\Plugins"
echo Removing plugin from: %cd%
echo.
if exist Everything (
    rmdir /s /q Everything 2>nul
    if exist Everything (
        echo Failed to delete directory: Everything
    ) else (
        echo EPT plugin deleted
    )
)
echo.
if exist Everything3 (
    rmdir /s /q Everything3 2>nul
    if exist Everything (
        echo Failed to delete directory: Everything3
    ) else (
        echo EPT3 plugin deleted
    )
)
echo.
cd %localappdata%\Microsoft\PowerToys\PowerToys Run\Settings\Plugins"
echo Removing saved settings from: %cd%
echo.
if exist "Community.PowerToys.Run.Plugin.Everything" (
    rmdir /s /q "Community.PowerToys.Run.Plugin.Everything" 2>nul
    if exist Everything (
        echo Failed to delete directory: "Community.PowerToys.Run.Plugin.Everything"
    ) else (
        echo EPT settings deleted
    )
)
echo.
if exist "Community.PowerToys.Run.Plugin.Everything3" (
    rmdir /s /q "Community.PowerToys.Run.Plugin.Everything3" 2>nul
    if exist Everything (
        echo Failed to delete directory: "Community.PowerToys.Run.Plugin.Everything3"
    ) else (
        echo EPT3 settings deleted
    )
)
echo.
echo Removing registry from: HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\EverythingPowerToys" 2>nul
if %ERRORLEVEL% EQU 0 (
    reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\EverythingPowerToys" /f
    if %ERRORLEVEL% EQU 1 (
        echo Failed to delete registry: "HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\EverythingPowerToys"
    ) else (
        echo EPT registry deleted
    )
)
echo.
reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\EverythingPowerToys3" 2>nul
if %ERRORLEVEL% EQU 0 (
    reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\EverythingPowerToys3" /f
    if %ERRORLEVEL% EQU 1 (
        echo Failed to delete registry: "HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\EverythingPowerToys3"
    ) else (
        echo EPT3 registry deleted
    )
)
echo.
echo Uninstall complete.
echo.
echo If you see any error messages above, then something went wrong
pause
exit