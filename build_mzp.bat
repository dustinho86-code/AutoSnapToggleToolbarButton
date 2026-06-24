@echo off
:: ============================================================
:: build_mzp.bat - Builds the AutoSnapToggle.mzp installer
:: 
:: Requires: Python 3 with Pillow (pip install Pillow)
:: Output:   AutoSnapToggle.mzp  (in this directory)
:: ============================================================

setlocal
set SCRIPT_DIR=%~dp0
set OUT_MZP=%SCRIPT_DIR%AutoSnapToggle.mzp

echo.
echo === AutoSnapToggle MZP Builder ===
echo.

:: Step 1: Generate icon BMP files
echo [1/3] Generating icon BMPs...
python "%SCRIPT_DIR%create_icons.py"
if errorlevel 1 (
    echo ERROR: Icon generation failed. Make sure Python and Pillow are installed.
    echo        Run: pip install Pillow
    pause
    exit /b 1
)

:: Step 2: Check all required files exist
echo.
echo [2/3] Checking required files...
set MISSING=0
for %%F in (
    "AutoSnapToggle_Startup.ms"
    "Custom Tools-AutoSnapToggleToolbarButton.mcr"
    "AutoSnapToggle_Install.ms"
    "AutoSnapToggle_16i.bmp"
    "AutoSnapToggle_24i.bmp"
    "AutoSnapToggle_16a.bmp"
    "AutoSnapToggle_24a.bmp"
) do (
    if not exist "%SCRIPT_DIR%%%~F" (
        echo   MISSING: %%~F
        set MISSING=1
    ) else (
        echo   OK: %%~F
    )
)
if "%MISSING%"=="1" (
    echo.
    echo ERROR: Some files are missing. Cannot build MZP.
    pause
    exit /b 1
)

:: Step 3: Create the MZP (which is just a ZIP renamed to .mzp)
echo.
echo [3/3] Creating MZP package...

:: Use PowerShell to create the ZIP/MZP
powershell -NoProfile -ExecutionPolicy Bypass -Command ^
    "$src = '%SCRIPT_DIR%'; " ^
    "$out = '%OUT_MZP%'; " ^
    "if (Test-Path $out) { Remove-Item $out -Force }; " ^
    "$files = @( " ^
    "  'AutoSnapToggle_Startup.ms', " ^
    "  'Custom Tools-AutoSnapToggleToolbarButton.mcr', " ^
    "  'AutoSnapToggle_Install.ms', " ^
    "  'AutoSnapToggle_16i.bmp', " ^
    "  'AutoSnapToggle_24i.bmp', " ^
    "  'AutoSnapToggle_16a.bmp', " ^
    "  'AutoSnapToggle_24a.bmp', " ^
    "  'mzp.run' " ^
    "); " ^
    "Add-Type -Assembly 'System.IO.Compression.FileSystem'; " ^
    "$zip = [System.IO.Compression.ZipFile]::Open($out, 'Create'); " ^
    "foreach ($f in $files) { " ^
    "  [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, (Join-Path $src $f), $f) | Out-Null; " ^
    "}; " ^
    "$zip.Dispose(); " ^
    "Write-Host ('Created: ' + $out)"

if errorlevel 1 (
    echo ERROR: Failed to create MZP package.
    pause
    exit /b 1
)

echo.
echo ============================================
echo  SUCCESS! Package created:
echo  %OUT_MZP%
echo.
echo  To install in 3ds Max:
echo    Drag-and-drop AutoSnapToggle.mzp onto the
echo    3ds Max viewport, or use:
echo    MAXScript > Run Script > select the .mzp
echo ============================================
echo.
pause
