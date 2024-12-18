<div align="center">

# ![](https://rawcdn.githack.com/lin-ycv/EverythingPowerToys/69b10312bfb596089d1f54c9977b8cceca549221/Images/Everything.light.png?min=1) EverythingPowerToys Wiki

</div>

EverythingPowerToys (EPT) is a plugin for the program [PowerToys Run (PTR)](https://learn.microsoft.com/en-us/windows/powertoys/run)<br>
This adds the ability to search the computer for files and folders using [Everything](https://www.voidtools.com/) inside PTR

## Prerequisites

The following programs needs to be installed and running to use EPT

- [PowerToys](https://learn.microsoft.com/en-us/windows/powertoys/install)
- Everything [1.4](https://www.voidtools.com/downloads/) or [1.5a](https://www.voidtools.com/everything-1.5a/)
  - non-lite version of Everything required, lite does not support IPC
  - 1.5a is recommended as it provides more features
  - 1.5a requires you to [disable alpha instance](https://github.com/lin-ycv/EverythingPowerToys/issues/74#issuecomment-1925755705)

## EPT Installation methods

1) [Chocolatey](https://chocolatey.org/install) : `choco install everythingpowertoys`
    - Chocolatey needs to be installed separately
    - Chocolatey package updates pretty fast
    - Only published x64, not ARM64
    - Chocolately dependencies will only check for `Everything 1.4`
      > PowerToys: `choco install powertoys`
2) [Scoop](https://scoop.sh/) : `scoop bucket add extras | scoop install extras/everything-powertoys`
    - Scoop needs to be installed separately
    - Scoop package updates pretty fast
    - Autodetects x64 or ARM64
    - Dependencies are only listed as suggestions, needs to be installed separately
      > PowerToys: `scoop bucket add extras | scoop install extras/powertoys`<br>
      > Everything: `scoop bucket add extras | scoop install extras/everything` OR `scoop bucket add versions | scoop install versions/everything-alpha`
3) [Self-Extraction Installer](https://github.com/lin-ycv/EverythingPowerToys/releases/latest) (EXE) :
    - Some AV will detect the installer as malicious, either allow the EXE or use the ZIP file instead
    - Powertoys and Everything needs to be installed separately
    - Have both x64 and ARM64
      - If you're unsure whether to use x64 or ARM64, try x64 first.
    1) Exit Powertoys
    2) Run EXE
    3) Restart PowerToys
4) [Manual Installation](https://github.com/lin-ycv/EverythingPowerToys/releases/latest) (ZIP) :
    - Powertoys and Everything needs to be installed separately 
    - Have both x64 and ARM64
      - If you're unsure whether to use x64 or ARM64, try x64 first.
    1) Exit Powertoys
    2) Extract the folder in the zip file to `%LOCALAPPDATA%\Microsoft\PowerToys\PowerToys Run\Plugins`
    3) Restart PowerToys
5) ~~[WinGet](https://github.com/microsoft/winget-cli/releases/latest) : `winget install lin-ycv.EverythingPowerToys`~~
    - WinGet comes preinstalled with Windows 11 and Windows 10 version 1809+
    - **WinGet package updates require review, newest version is not immediately available after an update.**
      - Due to [AV False-Positives](https://github.com/microsoft/winget-pkgs/pull/190443#issuecomment-2508047450), new releases cannot be push onto winget
      - Support for Winget is dropped from 0.86.0 and onwards, older published versions will remain in place
      - I've tried `NSIS`, `Inno Setup`, `WinRAR`, `7zip`, and various self coded installers, none of them could create a clean exe installer that doesn't trip AV FP
      - If you have a solution, please open a [PR](https://github.com/lin-ycv/EverythingPowerToys/pulls) or [Discussion](https://github.com/lin-ycv/EverythingPowerToys/discussions/new/choose)
    - No dependencies are listed, install Powertoys and Everything separately
      > PowerToys: `winget install microsoft.powertoys`<br>
      > Everything: `winget install voidtools.everything` OR `winget install voidtools.everything.alpha`

## Plugin Features

For an explanation of all the features and settings of this plugin, please visit the [features page](https://github.com/lin-ycv/EverythingPowerToys/wiki/Features)

## Support and Feedback

You can report bugs via [GitHub Issues](https://github.com/lin-ycv/EverythingPowerToys/issues). Alternatively, if you're familiar with coding, you can address the bug yourself and submit a [Pull Request](https://github.com/lin-ycv/EverythingPowerToys/pulls) with the fix.

For support or feedback, please utilize [GitHub Discussions](https://github.com/lin-ycv/EverythingPowerToys/discussions).

## Developers and Contributors

If you want to contribute to this project, visit the [developer page](https://github.com/lin-ycv/EverythingPowerToys/wiki/Developer) to get started.