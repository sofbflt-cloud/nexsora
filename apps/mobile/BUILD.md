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

The APK connects to separately hosted Immich, AppFlowy-compatible, Plane and Twenty servers. It does not bundle server processes or databases. The workflow artifact is a development preview until production signing and deployment/security gates are completed.
