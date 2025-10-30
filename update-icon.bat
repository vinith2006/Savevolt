@echo off
echo.
echo ====================================
echo   SaveVolt Icon Update Helper
echo ====================================
echo.
echo Step 1: Go to https://icon.kitchen/
echo Step 2: Upload your SaveVolt icon
echo Step 3: Download the generated icons
echo Step 4: Extract the ZIP file
echo.
echo Step 5: Copy the Android icons from the extracted folder:
echo.
echo   From: android/res/mipmap-*/ic_launcher.png
echo   To:   android/app/src/main/res/mipmap-*/ic_launcher.png
echo.
echo   From: android/res/mipmap-*/ic_launcher_round.png  
echo   To:   android/app/src/main/res/mipmap-*/ic_launcher_round.png
echo.
echo Step 6: Rebuild the app
echo.
pause
npm run android
