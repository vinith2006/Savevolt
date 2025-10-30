# Quick Icon Update Script
# Just save your SaveVolt icon as "SaveVolt-icon.png" in this directory and run this script

$iconSource = "SaveVolt-icon.png"

Write-Host "🎨 Updating SaveVolt App Icon..." -ForegroundColor Cyan
Write-Host ""

# Check if source exists
if (-not (Test-Path $iconSource)) {
    Write-Host "❌ Please save your SaveVolt icon as 'SaveVolt-icon.png' in this directory" -ForegroundColor Red
    Write-Host ""
    Write-Host "Current directory: $PWD" -ForegroundColor Yellow
    exit 1
}

Write-Host "✓ Found icon: $iconSource" -ForegroundColor Green

# Install ImageMagick if needed
try {
    magick -version | Out-Null
    Write-Host "✓ ImageMagick is installed" -ForegroundColor Green
} catch {
    Write-Host "⚠ ImageMagick not found. Installing via Chocolatey..." -ForegroundColor Yellow
    
    # Check if Chocolatey is installed
    try {
        choco -v | Out-Null
        Write-Host "Installing ImageMagick..."
        choco install imagemagick -y
    } catch {
        Write-Host ""
        Write-Host "Please install ImageMagick manually:" -ForegroundColor Yellow
        Write-Host "1. Download from: https://imagemagick.org/script/download.php#windows" -ForegroundColor White
        Write-Host "2. Or use online tool: https://icon.kitchen (upload your image)" -ForegroundColor White
        Write-Host ""
        Write-Host "Alternative: Use the online icon generator at https://icon.kitchen" -ForegroundColor Cyan
        Write-Host "  1. Upload SaveVolt-icon.png" -ForegroundColor White
        Write-Host "  2. Download generated icons" -ForegroundColor White
        Write-Host "  3. Extract to android/app/src/main/res/ folders" -ForegroundColor White
        exit 1
    }
}

Write-Host ""
Write-Host "Generating Android icons..." -ForegroundColor Cyan

# Android icon sizes
$sizes = @{
    "mdpi" = 48
    "hdpi" = 72
    "xhdpi" = 96
    "xxhdpi" = 144
    "xxxhdpi" = 192
}

foreach ($density in $sizes.Keys) {
    $size = $sizes[$density]
    $dir = "android\app\src\main\res\mipmap-$density"
    
    Write-Host "  → Generating $density ($size x $size)..." -ForegroundColor Gray
    
    # Square icon
    magick convert $iconSource -resize "${size}x${size}" "$dir\ic_launcher.png"
    
    # Round icon
    magick convert $iconSource -resize "${size}x${size}" "$dir\ic_launcher_round.png"
}

Write-Host ""
Write-Host "✅ All icons updated!" -ForegroundColor Green
Write-Host ""
Write-Host "📱 Next steps:" -ForegroundColor Cyan
Write-Host "  1. Uninstall the old app from your device" -ForegroundColor White
Write-Host "  2. Run: npm run android" -ForegroundColor White
Write-Host ""
Write-Host "The new SaveVolt icon will appear on your device! ⚡" -ForegroundColor Green
