# 📱 SaveVolt App Icon Setup Instructions

## Required Icon Sizes

### Android Icons Needed:
Copy your SaveVolt icon to these locations with these dimensions:

```
android/app/src/main/res/
├── mipmap-mdpi/
│   ├── ic_launcher.png (48x48)
│   └── ic_launcher_round.png (48x48)
├── mipmap-hdpi/
│   ├── ic_launcher.png (72x72)
│   └── ic_launcher_round.png (72x72)
├── mipmap-xhdpi/
│   ├── ic_launcher.png (96x96)
│   └── ic_launcher_round.png (96x96)
├── mipmap-xxhdpi/
│   ├── ic_launcher.png (144x144)
│   └── ic_launcher_round.png (144x144)
└── mipmap-xxxhdpi/
    ├── ic_launcher.png (192x192)
    └── ic_launcher_round.png (192x192)
```

### iOS Icons Needed:
Copy your SaveVolt icon to:
```
ios/SaveVolt/Images.xcassets/AppIcon.appiconset/
├── Icon-20@2x.png (40x40)
├── Icon-20@3x.png (60x60)
├── Icon-29@2x.png (58x58)
├── Icon-29@3x.png (87x87)
├── Icon-40@2x.png (80x80)
├── Icon-40@3x.png (120x120)
├── Icon-60@2x.png (120x120)
├── Icon-60@3x.png (180x180)
├── Icon-76.png (76x76)
├── Icon-76@2x.png (152x152)
├── Icon-83.5@2x.png (167x167)
└── Icon-1024.png (1024x1024)
```

## 🚀 Quick Setup Methods

### Method 1: Online Icon Generator (EASIEST)

1. **Visit**: https://icon.kitchen/
2. **Upload**: Your SaveVolt image (the one you provided)
3. **Configure**:
   - Select "iOS" and "Android"
   - Choose "Rounded" for Android
   - Background: Transparent or Blue gradient
4. **Download**: Generated package
5. **Extract**: 
   - Copy Android icons to `android/app/src/main/res/mipmap-*/`
   - Copy iOS icons to `ios/SaveVolt/Images.xcassets/AppIcon.appiconset/`

### Method 2: Use Image Editing Software

#### Using GIMP (Free):
1. Open SaveVolt image in GIMP
2. For each size needed:
   - Image → Scale Image → Set width/height
   - File → Export As → PNG
   - Save to appropriate folder

#### Using Photoshop:
1. Open SaveVolt image
2. Use "Image → Image Size" for each dimension
3. Save as PNG to appropriate folders

### Method 3: Use CLI Tool (For Developers)

Install ImageMagick:
```bash
# Windows (PowerShell as Admin)
choco install imagemagick

# Then run this script:
```

```bash
# Create Android icons
magick convert SaveVolt.png -resize 48x48 android/app/src/main/res/mipmap-mdpi/ic_launcher.png
magick convert SaveVolt.png -resize 72x72 android/app/src/main/res/mipmap-hdpi/ic_launcher.png
magick convert SaveVolt.png -resize 96x96 android/app/src/main/res/mipmap-xhdpi/ic_launcher.png
magick convert SaveVolt.png -resize 144x144 android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png
magick convert SaveVolt.png -resize 192x192 android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png

# Repeat for _round versions
```

## ✅ After Adding Icons

### Clean and Rebuild:

**Android:**
```bash
cd android
./gradlew clean
cd ..
npm run android
```

**iOS:**
```bash
cd ios
pod install
cd ..
npm run ios
```

## 🔍 Verify Installation

1. **Check file sizes**: Each icon file should be the correct dimensions
2. **Check file names**: Exact match required (case-sensitive)
3. **Rebuild app**: Clean build required to see changes
4. **Uninstall old app**: Remove previous installation first

## 📝 Notes

- Use **PNG format** with **transparent background** for best results
- Icons should be **square** (1:1 aspect ratio)
- Use **high resolution** source image (at least 1024x1024)
- **Rounded corners** are handled by OS automatically for Android
- For iOS, icons should have **NO rounded corners** (iOS adds them)

## 🎨 SaveVolt Icon Specifications

Your SaveVolt icon has:
- Shield with lightning bolt and upward arrow
- Blue-purple gradient background
- Green/lime accent colors
- Text "SaveVolt" below shield

Perfect for energy app! 💚⚡
