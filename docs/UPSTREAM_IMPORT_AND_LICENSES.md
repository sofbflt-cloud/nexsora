# Upstream import and licence controls

Pinned tags and immutable SHAs are in UPSTREAMS.yml.

- Immich v3.4.2 — AGPL-3.0.
- AppFlowy 0.15.3 — root AGPL-3.0; review package-level and vendored notices.
- Plane v1.5.1 — AGPL-3.0.
- Twenty twenty/v2.70.0 — mixed AGPL-3.0, MIT and separately commercially licensed files.

Twenty's root LICENSE states that files marked /* @license Enterprise */ are governed by its Commercial License. The commercial terms require a valid Enterprise subscription for production use and prohibit copying, merging, publishing, distributing, sublicensing or selling those files without that subscription. Its licence also contains an Application Exception for independent apps that only use published APIs/SDKs and do not incorporate or modify Twenty source. Nexora pins Twenty as a submodule instead of copying its source into the public repo.

The AppFlowy repository here is the Flutter/Rust client/core, not the sync server. The old AppFlowy-Cloud repository is archived. Do not treat it as a supported production backend. Resolve a compatible, maintained and licence-cleared sync backend before declaring AppFlowy cloud integration complete.

Immich, AppFlowy and Plane are imported as Git Subtree snapshots. Twenty is pinned as a git submodule because its repo is very large and contains mixed-licence files. Preserve notices and generate an SBOM. Respect AGPL network/source obligations for modified covered components.
