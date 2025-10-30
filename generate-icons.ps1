# SaveVolt Icon Generator Script for PowerShell
# Prerequisites: Install ImageMagick from https://imagemagick.org/

param(
    [string]$SourceImage = "SaveVolt.png"
)

Write-Host "🎨 SaveVolt Icon Generator" -ForegroundColor Cyan
Write-Host "=============================" -ForegroundColor Cyan
Write-Host ""

# Check if ImageMagick is installed
try {
    $magickVersion = magick -version 2>$null
    if (-not $magickVersion) {
        throw "ImageMagick not found"
    }
    Write-Host "✓ ImageMagick found" -ForegroundColor Green
} catch {
    Write-Host "✗ ImageMagick not installed" -ForegroundColor Red
    Write-Host "Please install ImageMagick from: https://imagemagick.org/" -ForegroundColor Yellow
    Write-Host "Or use online tool: https://icon.kitchen/" -ForegroundColor Yellow
    exit 1
}

# Check if source image exists
if (-not (Test-Path $SourceImage)) {
    Write-Host "✗ Source image not found: $SourceImage" -ForegroundColor Red
    Write-Host "Please provide SaveVolt.png in the current directory" -ForegroundColor Yellow
    exit 1
}

Write-Host "✓ Source image found: $SourceImage" -ForegroundColor Green
Write-Host ""

# Android Icon Sizes
$androidSizes = @{
    "mdpi" = 48
    "hdpi" = 72
    "xhdpi" = 96
    "xxhdpi" = 144
    "xxxhdpi" = 192
}

Write-Host "Generating Android Icons..." -ForegroundColor Cyan

foreach ($density in $androidSizes.Keys) {
    $size = $androidSizes[$density]
    $outputDir = "android\app\src\main\res\mipmap-$density"
    
    # Create directory if it doesn't exist
    if (-not (Test-Path $outputDir)) {
        New-Item -ItemType Directory -Path $outputDir -Force | Out-Null
    }
    
    # Generate square icon
    Write-Host "  → mipmap-$density/ic_launcher.png ($size x $size)" -ForegroundColor Gray
    magick convert $SourceImage -resize "${size}x${size}" "$outputDir\ic_launcher.png"
    
    # Generate round icon
    Write-Host "  → mipmap-$density/ic_launcher_round.png ($size x $size)" -ForegroundColor Gray
    magick convert $SourceImage -resize "${size}x${size}" "$outputDir\ic_launcher_round.png"
}

Write-Host "✓ Android icons generated" -ForegroundColor Green
Write-Host ""

# iOS Icon Sizes
$iosSizes = @{
    "Icon-20@2x.png" = 40
    "Icon-20@3x.png" = 60
    "Icon-29@2x.png" = 58
    "Icon-29@3x.png" = 87
    "Icon-40@2x.png" = 80
    "Icon-40@3x.png" = 120
    "Icon-60@2x.png" = 120
    "Icon-60@3x.png" = 180
    "Icon-76.png" = 76
    "Icon-76@2x.png" = 152
    "Icon-83.5@2x.png" = 167
    "Icon-1024.png" = 1024
}

Write-Host "Generating iOS Icons..." -ForegroundColor Cyan

$iosOutputDir = "ios\AppathonDemo\Images.xcassets\AppIcon.appiconset"

if (-not (Test-Path $iosOutputDir)) {
    New-Item -ItemType Directory -Path $iosOutputDir -Force | Out-Null
}

foreach ($filename in $iosSizes.Keys) {
    $size = $iosSizes[$filename]
    Write-Host "  → $filename ($size x $size)" -ForegroundColor Gray
    magick convert $SourceImage -resize "${size}x${size}" "$iosOutputDir\$filename"
}

Write-Host "✓ iOS icons generated" -ForegroundColor Green
Write-Host ""

Write-Host "🎉 All icons generated successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Clean build: cd android && .\gradlew clean && cd .." -ForegroundColor White
Write-Host "  2. Run app: npm run android" -ForegroundColor White
Write-Host "  3. For iOS: cd ios && pod install && cd .." -ForegroundColor White
Write-Host ""
