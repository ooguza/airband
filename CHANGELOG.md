# Changelog

## 1.1.0 / build 2 — macOS 15 compatibility and Turkish localization

### Compatibility

- Set the minimum deployment target to macOS 15.0 in SwiftPM and the app bundle.
- Pass the actual SDK and minimum system version to the linker for Apple Silicon release builds.
- Bundle a macOS 15-compatible `AppIcon.icns` instead of using the newer icon compilation pipeline.
- Use a separate application identifier and preferences from the upstream installation.

### Localization

- Added Foundation localization and SwiftPM resource packaging.
- Added 82 interface keys and native microphone permission descriptions in Turkish and English.
- Localized status labels, pause reasons, options, and accessibility text.
- Widened custom menu rows from 280 to 340 points.
- Use the native macOS per-app language preference for language selection.

### Updates and packaging

- Removed the remote update feed, public key, and service declarations for this adaptation; automatic update flags remain disabled.
- Removed the main app's Sparkle mach-lookup exceptions while preserving the sandbox and microphone entitlement.
- Retained the Sparkle 2.10.1 dependency; remote updates are not enabled.
- Default to ad-hoc signing in the build and DMG scripts, with an optional custom signing identity.
- Excluded the upstream-specific release script, mirror workflow, and custom CI runner configuration from this source distribution.

### Tests

- Check localization resources, nonempty translations, matching keys, and format specifiers.
- Verify that this adaptation's configuration disables remote updates.
- All 53 automated tests passed. The audio engine's transition order and core behavior were not changed.

See the [README](README.md#upstream-project-and-attribution) for source provenance and upstream attribution.
