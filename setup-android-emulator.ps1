# Android Emulator Setup Script
Write-Host "=== Android Emulator Setup ===" -ForegroundColor Cyan
Write-Host ""

$sdkPath = "E:\Program Files\Android\Sdk"

if (-not (Test-Path $sdkPath)) {
    Write-Host "ERROR: Android SDK not found at $sdkPath" -ForegroundColor Red
    exit 1
}

Write-Host "[OK] Android SDK found at: $sdkPath" -ForegroundColor Green

$cmdlineToolsPath = "$sdkPath\cmdline-tools"
$hasCmdlineTools = $false
$avdmanager = ""
$sdkmanager = ""

if (Test-Path $cmdlineToolsPath) {
    $tools = Get-ChildItem $cmdlineToolsPath -Directory -ErrorAction SilentlyContinue
    if ($null -ne $tools -and $tools.Count -gt 0) {
        $hasCmdlineTools = $true
        $latestTool = $tools | Sort-Object Name -Descending | Select-Object -First 1
        $avdmanager = Join-Path $latestTool.FullName "bin\avdmanager.bat"
        $sdkmanager = Join-Path $latestTool.FullName "bin\sdkmanager.bat"
    }
}

if ($hasCmdlineTools) {
    Write-Host "[OK] Command-line tools found" -ForegroundColor Green
    Write-Host ""
    Write-Host "To create an emulator, run:" -ForegroundColor Yellow
    Write-Host "  1. Install a system image:" -ForegroundColor Yellow
    Write-Host "     & '$sdkmanager' 'system-images;android-33;google_apis;x86_64'" -ForegroundColor White
    Write-Host ""
    Write-Host "  2. Create an AVD:" -ForegroundColor Yellow
    Write-Host "     & '$avdmanager' create avd -n flutter_emulator -k 'system-images;android-33;google_apis;x86_64' -d 'pixel_5'" -ForegroundColor White
}
else {
    Write-Host "[WARNING] Command-line tools not found" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "RECOMMENDED: Use Android Studio GUI to create an emulator:" -ForegroundColor Cyan
    Write-Host "  1. Open Android Studio (E:\Program Files\Android Studio)" -ForegroundColor White
    Write-Host "  2. Go to: Tools > Device Manager" -ForegroundColor White
    Write-Host "  3. Click 'Create Device'" -ForegroundColor White
    Write-Host "  4. Select a device (e.g., Pixel 5)" -ForegroundColor White
    Write-Host "  5. Download a system image if needed (e.g., Android 13 - Tiramisu)" -ForegroundColor White
    Write-Host "  6. Click 'Finish' to create the emulator" -ForegroundColor White
    Write-Host ""
    Write-Host "ALTERNATIVE: Install command-line tools:" -ForegroundColor Cyan
    Write-Host "  1. Download from: https://developer.android.com/studio#command-line-tools-only" -ForegroundColor White
    Write-Host "  2. Extract to: $sdkPath\cmdline-tools\latest\" -ForegroundColor White
    Write-Host "  3. Then run this script again" -ForegroundColor White
}

Write-Host ""
Write-Host "After creating an emulator, verify with:" -ForegroundColor Cyan
Write-Host "  flutter emulators" -ForegroundColor White
Write-Host "  flutter emulators --launch <emulator_name>" -ForegroundColor White
