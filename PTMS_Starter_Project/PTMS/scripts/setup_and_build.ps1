$ErrorActionPreference = 'Stop'
if (-not (Get-Command flutter -ErrorAction SilentlyContinue)) { throw 'Flutter غير مثبت أو غير موجود في PATH.' }
flutter doctor
if (-not (Test-Path 'android')) { flutter create --platforms=android . }
flutter pub get
flutter analyze
flutter test
flutter build apk --release
Write-Host 'APK: build\app\outputs\flutter-apk\app-release.apk' -ForegroundColor Green
