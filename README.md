# NEXORA
**Unified Business & Productivity Platform**  
Developer: **MOUHAMED MA** · GitHub: [@sofbflt-cloud](https://github.com/sofbflt-cloud)

Nexora provides one Android client to access four independent products: Immich (media), AppFlowy (workspace), Plane (projects), and Twenty (CRM). The client is a Flutter navigation shell with WebView connections to separately deployed upstream services.

## Status: Development Preview — not production-ready
This repository contains the Nexora Android client, upstream import automation, legal drafts and CI. It is not a self-contained server bundle. The upstream services must be imported, deployed and secured separately. AppFlowy sync backend compatibility remains unresolved.

## Build an Android preview
Requirements: Flutter stable, Dart 3.11+, Android SDK, JDK 17.

    cd apps/mobile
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

APK: apps/mobile/build/app/outputs/flutter-apk/app-release.apk

GitHub Actions builds an unsigned preview APK and uploads it as an artifact. Configure protected signing secrets before public app-store distribution.

## Import upstream repositories
Review UPSTREAMS.yml and docs/UPSTREAM_IMPORT_AND_LICENSES.md, then run:

    bash scripts/import_upstreams.sh

Immich, AppFlowy and Plane are imported as pinned source snapshots extracted from pinned commit archives. Twenty is pinned as a Git submodule due its very large repository and separately commercially licensed Enterprise files. To fetch the submodule locally:

    git submodule update --init upstream/twenty

Do not copy or distribute Twenty files marked @license Enterprise without the required commercial subscription.

## Configure service connections
Install the APK and open Settings → Service connections. Enter HTTPS URLs for separately deployed Immich, AppFlowy-compatible, Plane and Twenty services. The APK does not contain their server stacks or databases. Each upstream handles its own login and server-side authorization.

## Privacy, terms and licences
Documents under legal/ are drafts. Complete the legal operator identity, address, support/privacy contacts, retention periods, hosting locations, processors and applicable jurisdiction, then obtain local legal review before public launch.

Nexora-authored code is intended to be AGPL-3.0-only. Upstream files retain their original licences and notices. See legal/THIRD_PARTY_NOTICES.md and docs/RELEASE_CHECKLIST.md.
