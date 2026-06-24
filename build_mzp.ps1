# build_mzp.ps1 - Creates AutoSnapToggle.mzp package

$src = "D:\project\AutoSnapToggleToolbarButton\"
$out = $src + "AutoSnapToggle.mzp"

if (Test-Path $out) { Remove-Item $out -Force }

$files = @(
    "AutoSnapToggle_Startup.ms",
    "Custom Tools-AutoSnapToggleToolbarButton.mcr",
    "AutoSnapToggle_Install.ms",
    "AutoSnapToggle_16i.bmp",
    "AutoSnapToggle_24i.bmp",
    "AutoSnapToggle_16a.bmp",
    "AutoSnapToggle_24a.bmp",
    "mzp.run"
)

Add-Type -Assembly "System.IO.Compression.FileSystem"
$zip = [System.IO.Compression.ZipFile]::Open($out, "Create")

foreach ($f in $files) {
    $full = Join-Path $src $f
    if (Test-Path $full) {
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $full, $f) | Out-Null
        Write-Host "  Added: $f"
    } else {
        Write-Host "  MISSING: $f" -ForegroundColor Red
    }
}

$zip.Dispose()
Write-Host "Created: $out"
