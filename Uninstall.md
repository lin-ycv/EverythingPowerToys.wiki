## Uninstall

If you ever feel like EPT isn't for you, you can simply delete the `everything` folder in `%LOCALAPPDATA%\Microsoft\PowerToys\PowerToys Run\Plugins`  

If you would like to further clear all saved settings and records, you can delete the `Community.PowerToys.Run.Plugin.Everything` folder in `%LOCALAPPDATA%\Microsoft\PowerToys\PowerToys Run\Settings\Plugins`

> **NOTE**  
> After v0.88.0 (excluding), the exe installer writes to the registry: `HKCU\Software\Microsoft\Windows\CurrentVersion\Uninstall\`.   

### Uninstall Script

Alternatively you can use the [uninstall batch script](resources/uninstall.bat), which will do the aforementioned step by executing the script below.  
If your `%localappdata%` isn't located on the C drive, change `C:` on the 6th line to match the your drive (ie: `D:`)

```bat
@echo off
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
```