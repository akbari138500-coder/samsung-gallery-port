# Samsung Gallery port for non-Samsung phones

Ports Samsung Gallery **16.0.00.47** (`com.sec.android.gallery3d`, arm64,
Android 11+, target SDK 37) to run on non-Samsung devices (tested target:
CMF Phone 1 / Nothing A015, Android 16).

## Source
Galaxy Store / Play will not serve this app to non-Samsung devices, and
Samsung's own update server only offers 15.8.03.2 (SDK 36) / 15.9.02.2
(SDK 37) — 16.0.00.47 is a One UI beta build listed on APKMirror
(2026-12-17, 70.03 MB). APKMirror blocks CI IPs, so CI fetches the
identical Samsung-signed file via Uptodown's mobile API and **verifies
SHA-256** `39f25e85…fe8424` before building. Original signing cert:
Samsung Corporation (CN=Samsung Cert, android.os@samsung.com).

## Patches
1. `uses-feature com.samsung.android.api.version.3001` and
   `com.samsung.feature.samsung_experience_mobile` → `required="false"`
   (otherwise install fails with MISSING_FEATURE on non-Samsung phones).
   All `uses-library` entries are already optional.
2. Stub classes for the Samsung framework classes the app references
   (125 stubs: `SemFloatingFeature`, `SemSystemProperties`, cover/allshare
   and media listener interfaces, …) returning safe defaults. Without
   them, classes implementing Samsung listener interfaces (e.g. the
   video thumbnail loader) fail to load on non-Samsung phones.
3. Samsung-only framework APIs on `android.*` classes neutralised:
   `Build.VERSION.SEM_PLATFORM_INT` reads → 0 (app then uses its
   `GedApiCompatImpl` fallback), unguarded `sem*` method calls
   (album-list binding, `GalleryTextView`, popover checks, …) → safe
   defaults, `semSetMarginsRelative` → AOSP `setMarginsRelative`.
4. Re-signed with a fresh key (Samsung signature checks, Samsung Cloud /
   account sync, Galaxy AI and Secure Folder features will not work).

## Build
Push to GitHub → Actions → *Build Samsung Gallery port* → artifact
`SamsungGallery-port`. Set repo secrets `KEYSTORE_B64` + `KEYSTORE_PASS`
(from the first run's `port.jks` artifact) so later builds update in place.

Not device-tested. Expected broken: Samsung Cloud/account sync, Galaxy AI
features, editor add-ons that call Samsung services, trash/Secure Folder
integration, Smart View/DLNA, Bixby.
