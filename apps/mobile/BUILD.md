# Android build

This directory contains the Nexora Flutter client.

Requirements: Flutter stable, Dart 3.11+, JDK 17 and Android SDK.

    python3 tool/generate_icon.py
    flutter pub get
    dart run flutter_launcher_icons
    flutter analyze
    flutter test
    flutter create --org com.nexora --project-name nexora --platforms=android .
    cd ../..
    bash scripts/configure_android_project.sh
    cd apps/mobile
    flutter build apk --release

The client uses HTTPS WebViews to connect to separately hosted Immich, AppFlowy-compatible, Plane and Twenty services. It does not bundle their server processes or databases.

The GitHub Actions workflow builds a development-preview APK and uploads it as a 30-day workflow artifact. Production distribution still requires signing, service deployment, legal completion, security review and physical-device QA.
