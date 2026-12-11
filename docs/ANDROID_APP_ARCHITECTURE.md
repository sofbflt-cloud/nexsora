# Android architecture

Nexora Android is one Flutter APK. It contains a native navigation shell and a WebView for each configured upstream web service. It is a client, not a server bundle.

- The APK does not contain PostgreSQL, Redis, Immich server, Plane server, Twenty server or AppFlowy sync infrastructure.
- Deploy each upstream service separately with an HTTPS hostname.
- Configure each base URL in Nexora Settings.
- Each upstream performs its own authentication and server-side authorization.
- Never embed service credentials, API tokens or production signing keys in the APK or repository.

The four upstream projects have different stacks and build systems. Copying their applications into one Flutter package does not create a working unified app and risks conflicts in lifecycle, routing, plugins and sync. The initial client shell preserves access to upstream web features. Native API-backed screens can replace WebView modules gradually.

The current navigation policy permits HTTPS. Before public release implement a per-service origin allowlist and test OAuth redirects, asset hosts, uploads/downloads, cookies and external links. WebView is not SSO, tenant isolation or a substitute for backend authorization.
