# Android release build: temporary lint workaround

On the Flutter 3.50.3 / Android Gradle Plugin 9.3.1 runner, `assembleRelease` failed inside `webview_flutter_android:lintVitalAnalyzeRelease`. The exception is thrown by the Android Lint UAST/JavaDoc parser while it analyzes generated Kotlin in the upstream Android WebView plugin; it is not a Dart analyzer or Nexora source error.

The Android Gradle plugin documents its own lint task as separate from Flutter analysis. A public CI incident reproduced the AGP 9.3.1 lint parser failure and confirmed that disabling `checkReleaseBuilds` removes the release-vital preflight which blocks assembly. See https://github.com/DevelopersCoffee/airo/issues/1533.

Nexora's Android setup script adds this temporary setting to the generated `android { lint { } }` block:

```kotlin
lint {
    checkReleaseBuilds = false
}
```

This is a disclosed coverage gap: Android-native release lint is temporarily disabled. The pipeline still requires Flutter static analysis, widget tests and a successful Gradle Release APK build. Re-enable native lint and remove the workaround after an upstream Android Gradle Plugin patch resolves the UAST parser regression.

References:
- Flutter 3.50 Android toolchain defaults: https://docs.flutter.dev/release/breaking-changes/android-build-tool-minimum-versions
- AGP 9.3.1 lint engine crash report: https://github.com/DevelopersCoffee/airo/issues/1533
