# Android client architecture

Nexora Android is one Flutter APK containing a native navigation shell and WebView access to independently deployed upstream web services. It is a client, not a server bundle.

- The APK does not contain PostgreSQL, Redis, Immich server, Plane server, Twenty server or AppFlowy sync infrastructure.
- Deploy each upstream service separately with an HTTPS hostname.
- Configure each service base URL in Nexora Settings.
- Each upstream owns authentication and server-side authorization.
- Never embed service credentials, API tokens or signing keys in the APK/repository.

The upstream projects use different stacks and build systems. Copying all their applications into a single Flutter package does not create a working unified app. The initial shell preserves access to upstream web features. Native API-backed screens may replace individual WebView modules incrementally.

Current navigation permits HTTPS destinations. Before public release, implement per-service origin allowlists and test OAuth redirects, asset hosts, uploads/downloads, cookies and external links. WebView is not SSO, tenant isolation or a substitute for backend authorization.
