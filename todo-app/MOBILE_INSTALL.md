# Nexus To-Do Mobile App - Installation Guide

## 🚀 Step-by-Step Installation

### Step 1: Install Flutter SDK

#### On macOS:
```bash
# Using Homebrew
brew install flutter

# Or download from:
# https://flutter.dev/docs/get-started/install/macos
```

#### On Windows:
1. Download Flutter SDK: https://flutter.dev/docs/get-started/install/windows
2. Extract to `C:\src\flutter`
3. Add to PATH: `C:\src\flutter\bin`
4. Run: `flutter doctor` in Command Prompt

#### On Linux:
```bash
# Install dependencies
sudo apt-get update
sudo apt-get install git curl

# Download Flutter
git clone https://github.com/flutter/flutter.git -b stable

# Add to PATH
export PATH="$PATH:`pwd`/flutter/bin"
```

### Step 2: Verify Installation
```bash
flutter doctor
```

You should see:
- ✅ Flutter (Channel stable)
- ✅ Android toolchain (if developing for Android)
- ✅ Xcode (if developing for iOS)
- ✅ Android Studio / VS Code

### Step 3: Setup Project
```bash
# Navigate to mobile app
cd todo-app/mobile

# Get dependencies
flutter pub get

# Check setup
flutter doctor
```

### Step 4: Run the App

#### Android Emulator:
```bash
# List available devices
flutter devices

# Run app
flutter run

# Hot reload (during development)
# Press 'r' in terminal
```

#### iOS Simulator (Mac only):
```bash
# List simulators
flutter devices

# Run app
flutter run
```

#### Physical Device:

**Android:**
1. Enable Developer Mode (tap build number 7 times)
2. Enable USB Debugging
3. Connect via USB
4. Run: `flutter run`

**iOS:**
1. Connect via USB
2. Trust the computer on device
3. Run: `flutter run`

## 🛠️ Development Commands

```bash
# Get dependencies
flutter pub get

# Run app in debug mode
flutter run

# Run with verbose output
flutter run -v

# Hot reload (press 'r' in terminal)
# Hot restart (press 'R' in terminal)
# Quit (press 'q' in terminal)

# Clean build
flutter clean

# Analyze code
flutter analyze

# Format code
dart format .
```

## 📦 Build Release APK

```bash
# Build release APK
flutter build apk --release

# Output: build/app/outputs/flutter-apk/app-release.apk

# Install on device
adb install build/app/outputs/flutter-apk/app-release.apk
```

## 🍎 Build for iOS

```bash
# Build iOS app
flutter build ios --release

# Open in Xcode for signing and distribution
open ios/Runner.xcworkspace
```

## 🐛 Troubleshooting

### Flutter not found
```bash
# Add Flutter to PATH
export PATH="$PATH:[flutter installation path]/bin"

# Verify
flutter --version
```

### Gradle build errors
```bash
flutter clean
cd android && ./gradlew clean && cd ..
flutter pub get
flutter run
```

### No devices available
```bash
# For Android
flutter emulators
flutter emulators --launch Pixel_6_API_33

# For iOS
open -a Simulator
```

### Permission denied
```bash
# Make Flutter executable
chmod +x ~/path/to/flutter/bin/flutter
```

## 📱 Testing on Real Device

### Android:
1. Enable USB Debugging in Settings
2. Connect device via USB
3. Run: `flutter run`
4. Select device when prompted

### iOS:
1. Connect via USB
2. Tap "Trust" on device
3. Run: `flutter run`
4. Select device when prompted

## ✅ Quick Checklist

- [ ] Flutter SDK installed
- [ ] `flutter doctor` shows no errors
- [ ] Project dependencies installed (`flutter pub get`)
- [ ] Emulator or device connected
- [ ] App runs successfully (`flutter run`)
- [ ] Can add and save tasks
- [ ] Tasks persist after app restart

## 📚 Resources

- Flutter Docs: https://flutter.dev/docs
- Dart Docs: https://dart.dev/guides
- Material Design: https://material.io/design
- Flutter Codelabs: https://flutter.dev/codelabs

## 🆘 Need Help?

- Run `flutter doctor -v` for detailed diagnostics
- Check Flutter GitHub issues: https://github.com/flutter/flutter/issues
- Visit Stack Overflow: https://stackoverflow.com/questions/tagged/flutter
- Read Flutter docs: https://flutter.dev/docs/get-started

---

**Happy coding! 🎉**
