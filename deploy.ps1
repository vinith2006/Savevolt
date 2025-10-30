# SaveVolt Quick Deploy Script
# Builds release APK and prepares it for distribution

Write-Host ""
Write-Host "============================================" -ForegroundColor Cyan
Write-Host "   SaveVolt - Offline Deployment Builder   " -ForegroundColor Cyan
Write-Host "============================================" -ForegroundColor Cyan
Write-Host ""

# Step 1: Clean build
Write-Host "🧹 Cleaning previous builds..." -ForegroundColor Yellow
cd android
.\gradlew clean | Out-Null
cd ..
Write-Host "✓ Cleaned" -ForegroundColor Green
Write-Host ""

# Step 2: Build release APK
Write-Host "🔧 Building Release APK..." -ForegroundColor Yellow
Write-Host "   This may take 2-5 minutes..." -ForegroundColor Gray
cd android
.\gradlew assembleRelease
cd ..

$apkPath = "android\app\build\outputs\apk\release\app-release.apk"

if (Test-Path $apkPath) {
    Write-Host ""
    Write-Host "============================================" -ForegroundColor Green
    Write-Host "   ✅ BUILD SUCCESSFUL!" -ForegroundColor Green
    Write-Host "============================================" -ForegroundColor Green
    Write-Host ""
    
    # Get file info
    $fileInfo = Get-Item $apkPath
    $size = $fileInfo.Length / 1MB
    $sizeFormatted = [math]::Round($size, 2)
    
    # Display info
    Write-Host "📦 APK Details:" -ForegroundColor Cyan
    Write-Host "   Name: app-release.apk" -ForegroundColor White
    Write-Host "   Size: $sizeFormatted MB" -ForegroundColor White
    Write-Host "   Location: $apkPath" -ForegroundColor White
    Write-Host "   Created: $($fileInfo.LastWriteTime)" -ForegroundColor White
    Write-Host ""
    
    # Copy to easy location
    $deployFolder = ".\SaveVolt-Deploy"
    if (-not (Test-Path $deployFolder)) {
        New-Item -ItemType Directory -Path $deployFolder | Out-Null
    }
    
    $deployAPK = "$deployFolder\SaveVolt-v0.0.1.apk"
    Copy-Item $apkPath -Destination $deployAPK -Force
    
    Write-Host "📱 Deployment Package Created:" -ForegroundColor Cyan
    Write-Host "   Location: $deployAPK" -ForegroundColor White
    Write-Host ""
    
    # Create installation guide
    $guideContent = @"
# SaveVolt Installation Guide

## Install on Android Phone

1. **Transfer this APK to your phone**:
   - Via USB cable
   - Via email (email SaveVolt-v0.0.1.apk to yourself)
   - Via cloud (upload to Google Drive/Dropbox)

2. **On your phone**:
   - Open the APK file
   - If prompted, allow "Install from Unknown Sources"
   - Tap "Install"
   - Open SaveVolt app

3. **Enjoy!**
   - Works 100% offline
   - No internet required
   - All data stored locally on your device

## App Features

✅ Energy Dashboard
✅ Appliance Tracking
✅ Energy Trends & Graphs
✅ Energy Map (Visual Room Layout)
✅ Progress Goals & Badges
✅ Smart Energy Tips (with voice)
✅ Community Goals
✅ AI Chat Assistant
✅ PDF/CSV Reports
✅ Dark/Light Mode

## System Requirements

- Android 7.0 (Nougat) or higher
- ~100 MB free storage
- No internet required (fully offline)

## Support

App Name: SaveVolt
Version: 0.0.1
Package: com.appathondemo
Built: $(Get-Date -Format "yyyy-MM-dd HH:mm")

For demo purposes and personal use.

---
Built with ❤️ for sustainable energy management
"@
    
    Set-Content -Path "$deployFolder\INSTALLATION_GUIDE.txt" -Value $guideContent
    
    Write-Host "📋 Files in deployment folder:" -ForegroundColor Cyan
    Get-ChildItem $deployFolder | ForEach-Object {
        Write-Host "   - $($_.Name)" -ForegroundColor White
    }
    Write-Host ""
    
    # Open folder
    Write-Host "📂 Opening deployment folder..." -ForegroundColor Yellow
    Start-Sleep -Seconds 1
    explorer.exe $deployFolder
    
    Write-Host ""
    Write-Host "============================================" -ForegroundColor Green
    Write-Host "   🎉 READY FOR DEPLOYMENT!" -ForegroundColor Green
    Write-Host "============================================" -ForegroundColor Green
    Write-Host ""
    Write-Host "📱 Next Steps:" -ForegroundColor Yellow
    Write-Host ""
    Write-Host "   1. Copy SaveVolt-v0.0.1.apk to your phone" -ForegroundColor White
    Write-Host "   2. Open the APK on your phone" -ForegroundColor White
    Write-Host "   3. Allow installation" -ForegroundColor White
    Write-Host "   4. Install and enjoy!" -ForegroundColor White
    Write-Host ""
    Write-Host "💡 TIP: You can also:" -ForegroundColor Cyan
    Write-Host "   - Email the APK to yourself" -ForegroundColor Gray
    Write-Host "   - Upload to Google Drive and download on phone" -ForegroundColor Gray
    Write-Host "   - Transfer via USB cable" -ForegroundColor Gray
    Write-Host "   - Use ADB: adb install $deployAPK" -ForegroundColor Gray
    Write-Host ""
    Write-Host "🌟 SaveVolt is ready for the appathon!" -ForegroundColor Green
    Write-Host ""
    
} else {
    Write-Host ""
    Write-Host "============================================" -ForegroundColor Red
    Write-Host "   ❌ BUILD FAILED" -ForegroundColor Red
    Write-Host "============================================" -ForegroundColor Red
    Write-Host ""
    Write-Host "Please check the errors above and try again." -ForegroundColor Yellow
    Write-Host ""
}
