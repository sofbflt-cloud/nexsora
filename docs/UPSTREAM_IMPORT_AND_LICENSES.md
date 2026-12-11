# Upstream import and licence controls

Pinned tags and immutable commit SHAs are recorded in UPSTREAMS.yml.

- Immich v3.4.2 — AGPL-3.0.
- AppFlowy 0.15.3 — root AGPL-3.0; review package-level notices.
- Plane v1.5.1 — AGPL-3.0.
- Twenty twenty/v2.70.0 — mixed AGPL-3.0, MIT and separately commercially licensed files.

Immich, AppFlowy and Plane are imported as source snapshots extracted from the exact pinned commit archive. This copies their source tree into the Nexora repository but intentionally does not import their entire Git histories. The archive SHA is anchored to the immutable commit in UPSTREAMS.yml.

Twenty's root LICENSE states that files marked /* @license Enterprise */ are under a Commercial License. Production use requires the specified valid Enterprise subscription, and the commercial terms prohibit copying, merging, publishing, distributing, sublicensing or selling those files without that subscription. Its licence includes an Application Exception for independent apps that use public APIs/SDKs without incorporating or modifying Twenty source. Nexora pins Twenty as a Git submodule rather than copying its code into the public repository.

The AppFlowy repository here is the Flutter/Rust client/core, not a supported sync backend. The historical AppFlowy-Cloud repository is archived. Do not declare AppFlowy cloud collaboration complete until a compatible, maintained and licence-cleared backend has been selected and protocol-tested.

Preserve all upstream notices, review package-level licences and generate an SPDX/CycloneDX SBOM for every release. Respect AGPL network/source requirements for modified covered components.
