# 📱 Simple Icon Update Guide

## Quick Steps (No Tools Needed!)

### Option 1: Use Online Icon Generator (EASIEST - 2 minutes)

1. **Go to**: https://icon.kitchen/
2. **Click "Upload Image"** and select your SaveVolt icon
3. **Select platforms**: 
   - ✓ Android
   - ✓ iOS (optional)
4. **Configure**:
   - Shape: "Square" or "Rounded Square"
   - Background: "Transparent" or keep existing
5. **Click "Download"**
6. **Extract the ZIP file**
7. **Copy files**:
   ```
   From downloaded ZIP → To your project:
   
   android/res/mipmap-mdpi/ic_launcher.png 
     → android/app/src/main/res/mipmap-mdpi/ic_launcher.png
   
   android/res/mipmap-hdpi/ic_launcher.png
     → android/app/src/main/res/mipmap-hdpi/ic_launcher.png
   
   ... (repeat for all mipmap folders)
   ```
8. **Rebuild**:
   ```powershell
   npm run android
   ```

### Option 2: Manual Copy (If you have all sizes ready)

If you already have your SaveVolt icon in different sizes:

1. **Copy each size to its folder**:
   ```
   48x48   → android/app/src/main/res/mipmap-mdpi/ic_launcher.png
   72x72   → android/app/src/main/res/mipmap-hdpi/ic_launcher.png
   96x96   → android/app/src/main/res/mipmap-xhdpi/ic_launcher.png
   144x144 → android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png
   192x192 → android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png
   ```

2. **Also copy to the _round versions**:
   ```
   (same sizes) → ic_launcher_round.png
   ```

3. **Rebuild**:
   ```powershell
   npm run android
   ```

### Option 3: Use PowerShell Script (If ImageMagick installed)

1. **Save your SaveVolt icon as**: `SaveVolt-icon.png` (in project root)
2. **Run**:
   ```powershell
   .\update-icon.ps1
   ```
3. **Done!** Icons generated automatically

## ⚡ Quick Rebuild

After updating icons:

```powershell
# Uninstall old app from device first (important!)
# Then run:
npm run android
```

## ✅ Verify

Look for "SaveVolt" with your new icon on the home screen!

---

**Recommended**: Use Option 1 (icon.kitchen) - fastest and easiest! 🚀
