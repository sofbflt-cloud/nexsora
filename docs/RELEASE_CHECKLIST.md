# Nexora release checklist

## Sources and law
- [ ] Verify upstream tags and immutable SHAs.
- [ ] Import Immich, AppFlowy and Plane source snapshots with notices.
- [ ] Keep Twenty Commercial License files out of Nexora distribution/use unless subscribed.
- [ ] Resolve AppFlowy backend compatibility and licence.
- [ ] Generate SBOM and review all dependency licences.
- [ ] Complete legal operator identity, address, support/privacy contacts and jurisdiction.
- [ ] Publish privacy and terms at official HTTPS URLs after legal review.

## Backend and security
- [ ] Deploy all upstream servers over HTTPS.
- [ ] Configure authentication, MFA and least-privilege access.
- [ ] Test tenant isolation on every service.
- [ ] Implement strict WebView origin allowlists.
- [ ] Test OAuth, cookies, upload/download and Android back navigation.
- [ ] Configure monitoring, incident response and rate limits.
- [ ] Test backup, restore, account deletion and data export.
- [ ] Remove secrets from repository and APK.

## Android and store
- [ ] Configure production signing through protected GitHub secrets.
- [ ] Build APK/AAB and verify SHA-256.
- [ ] Test physical Android devices and supported API levels.
- [ ] Complete Google Play Data Safety, permissions and content rating.
- [ ] Verify public privacy/terms links.
- [ ] Obtain security and legal approval before production.
