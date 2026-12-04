# Airband

A macOS menu bar app that attempts to enable 48 kHz Stereo HFP while using the AirPods microphone. This repository is an independent adaptation with **macOS 15 compatibility and native Turkish localization**.

## Upstream project and attribution

Airband was created by **Kaeden Murphy**. The audio engine, application architecture, and visual assets come from the upstream project.

- **Upstream project:** [tangled.org/kaeden.codes/airband](https://tangled.org/kaeden.codes/airband)
- **Upstream GitHub mirror:** [kaedendev/airband](https://github.com/kaedendev/airband)
- **Base commit:** [`a4832a2e2e126e62a24b13172f2db207d5eb4c43`](https://github.com/kaedendev/airband/commit/a4832a2e2e126e62a24b13172f2db207d5eb4c43)
- **License:** [MIT](LICENSE), with the original copyright notice preserved.

This repository contains a source snapshot from the commit above, adapted with the changes below. It is not an official upstream distribution, and earlier Git history has not been imported.

## Changes in this version

- Lowered the minimum macOS deployment target from 26 to **15.0** and adapted building and packaging for Apple Silicon.
- Added a macOS 15-compatible `.icns` icon to the app bundle.
- Added **native Turkish and English localization** for menus, status messages, accessibility labels, and the microphone permission description. Both languages cover 82 interface keys.
- Widened custom menu rows to accommodate longer Turkish text.
- Added tests for localization resource loading, translation keys, and format specifiers.
- Used a separate application identifier (`codes.kaeden.airband.local15`). The existing local installation name remains `Airband Local`.
- **Disabled remote updates** to prevent this compatible build from being replaced by the upstream macOS 26 distribution. Removed the update feed, public key, and update service declarations. The Sparkle dependency and related source code remain in place.
- Preserved App Sandbox and microphone access. No network or Bluetooth entitlement was added to the main app.
- Made local ad-hoc signing the packaging default, without depending on the upstream maintainer's signing identity or release infrastructure.

Details: [Changelog](CHANGELOG.md) · [Settings guide (Turkish)](docs/ayarlar.md)

## Requirements and scope

- **Runtime:** macOS 15.0 or later, Apple Silicon, and a headset and system that support Stereo HFP.
- **Verified environment:** macOS 15.7.5, M3 Max, AirPods Pro 3.
- **Build tools:** Swift 6.2 toolchain and macOS 26 SDK or newer. Local validation used Xcode 26.3, Swift 6.2.4, and SDK 26.2.
- Intel Macs, other headsets, and other macOS versions have not been verified for this adaptation. This is not an iPhone app.

The app relies on undocumented Apple CoreAudio/Bluetooth properties. Operating system or headset firmware changes may affect its behavior.

## Build from source

```sh
git clone https://github.com/ooguza/airband.git
cd airband
swift test
./scripts/build-app.sh
```

Output: `dist/Airband.app`. The script builds for Apple Silicon and uses ad-hoc signing by default. This output is not notarized. If you have a valid signing identity, you can specify it with `SIGN_IDENTITY`; notarization must be performed separately.

To install locally alongside the upstream app:

```sh
ditto dist/Airband.app "/Applications/Airband Local.app"
open "/Applications/Airband Local.app"
```

The app appears in the menu bar. **Instant Mic** requires microphone permission. To change the app's language, go to **System Settings → General → Language & Region → Applications**, then relaunch the app. There is no need to change the system language.

## Usage and limitations

1. Connect supported AirPods to your Mac and turn on the main switch in the menu bar.
2. If a transition is pending, briefly pause audio playback. Some apps keep their audio output connection open even while paused.
3. Bluetooth keyboards, mice, or controllers may cause macOS to block Stereo HFP. Check the Diagnostics section for the current state.
4. **Instant Mic** keeps the microphone connection ready to reduce connection setup time when another app requests microphone access. Airband does not record or store audio. The `<100 ms` target shown in the interface has not been measured in this adaptation.

**A 48 kHz reading alone does not prove that Stereo HFP is active.** A2DP music mode can also operate at 48 kHz. Check the profile and input activity together in Diagnostics.

During local hardware verification, after disconnecting Bluetooth keyboard and mouse connections, the `tsco` profile, 48,000 Hz output, `stereo_allowed=true`, and `input_running=true` were observed together. Battery consumption, end-to-end latency, and subjective audio quality were not measured. Spatial Audio and headset controls may behave differently.

## Validation

- All 53 automated tests passed.
- The release app bundle built successfully and passed strict code signature verification.
- The binary's minimum macOS version was confirmed as 15.0, with an SDK stamp of 26.2.
- Turkish and English resource loading and the Turkish menu appearance were verified.

These results apply to the local test environment and do not guarantee compatibility with every supported device.
