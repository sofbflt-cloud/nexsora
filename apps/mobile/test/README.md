# Widget tests

Tests inject InMemorySharedPreferencesAsync through SharedPreferencesAsyncPlatform.instance.
This avoids the legacy SharedPreferences mock and keeps tests isolated from native platform channels.
