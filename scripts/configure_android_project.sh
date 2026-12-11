#!/usr/bin/env bash
set -Eeuo pipefail
ROOT="$(git rev-parse --show-toplevel)"
MANIFEST="$ROOT/apps/mobile/android/app/src/main/AndroidManifest.xml"
test -f "$MANIFEST"
python3 - "$MANIFEST" <<'PY'
from pathlib import Path
import sys
p = Path(sys.argv[1])
s = p.read_text().replace('android:label="app"', 'android:label="Nexora"')
s = s.replace('android:allowBackup="true"', 'android:allowBackup="false"')
if 'android.permission.INTERNET' not in s:
    s = s.replace('<manifest xmlns:android="http://schemas.android.com/apk/res/android">',
                  '<manifest xmlns:android="http://schemas.android.com/apk/res/android">\n    <uses-permission android:name="android.permission.INTERNET" />')
p.write_text(s)
PY
if [[ -f "$ROOT/apps/mobile/android/app/build.gradle.kts" ]]; then
  sed -i 's/minSdk = flutter.minSdkVersion/minSdk = 24/' "$ROOT/apps/mobile/android/app/build.gradle.kts"
fi
