# Photo frame kiosk

Home HQ's Android WebView kiosk, built with this project's `smoking.html`
bundled inside the APK. The local origin `http://127.0.0.1:8765/` is answered
from APK assets by the WebView; no HTTP server or Mac is required.
The app accepts only bundled URLs and has no Internet or network-state permission.

Source: [wesbos/photo-frame-dashboard](https://github.com/wesbos/photo-frame-dashboard/tree/346b712b8f3c42e7407baae3c620116ebae9c85e/dashboard/kiosk),
commit `346b712b8f3c42e7407baae3c620116ebae9c85e`, copied to `upstream/` with
its license. Local changes set the default URL to the bundled page, let
the build script accept `KIOSK_KEYSTORE`, and make the optional Menu button
appear on a tap and hide after two seconds. Another tap resets the timer;
opening the controls or leaving the kiosk hides the button immediately.
Wi-Fi controls, connectivity monitoring, captive-portal probes, network-time
recovery, and network retry handling have been removed. Failed page loads offer
a manual Reload button.

The copied upstream README has been replaced by this project's instructions.
For the original feature documentation, see the
[upstream kiosk README at the copied commit](https://github.com/wesbos/photo-frame-dashboard/blob/346b712b8f3c42e7407baae3c620116ebae9c85e/dashboard/kiosk/README.md).
The upstream MIT copyright and license remain in [upstream/LICENSE](upstream/LICENSE).
See the [file structure](../AGENTS.md#file-structure) for the source and
generated directories.

## Build and update

```sh
bash kiosk/build-smoking.sh
adb -d install -r artifacts/smoking-kiosk.apk
adb -d shell am start -n com.wesbos.homehq/.MainActivity --es url http://127.0.0.1:8765/ --ez menu_button true
```

Edit the root `smoking.html`, then rebuild and reinstall to update the page.
The wrapper copies it to `kiosk/site/index.html` on every build. The APK uses
Android API 23 minimum and targets API 28. Do not delete the signing key at
`.build-tools/signing/christmas.keystore`: future updates need the same key.
It is a local debug signing key, not a production release credential.

To restore the Christmas page, build with `bash kiosk/build-christmas.sh` and
install `artifacts/christmas-kiosk.apk` instead. Both builds update Home HQ
with the same signing key and preserve its saved Home and Menu settings.

The build tools are local to `.build-tools/`, not installed system-wide:

| Archive | Official source | SHA-256 |
| --- | --- | --- |
| Temurin 17.0.21.1+2, macOS ARM64 JDK | [Adoptium release](https://github.com/adoptium/temurin17-binaries/releases/tag/jdk-17.0.21.1%2B2) | `2a88ccb044a8fb00957be93245da6357c11b55717511509d147cbcc5d93b2109` |
| Android build-tools 34.0.0, macOS | [Google archive](https://dl.google.com/android/repository/build-tools_r34-macosx.zip) | `76bf668fe037b1a69197e298ddae5633d4d7f0f41af7ed17e537c80c1ed8a6f3` |
| Android platform 34 extension 12 | [Google archive](https://dl.google.com/android/repository/platform-34-ext12_r01.zip) | `b8349ff89d0bc40d26c712dcc5eb36ee60f40e203d7589bd4599b9237e98329a` |

The JDK checksum matched Adoptium's SHA-256; SDK archive checksums matched
Google's repository metadata, and the SHA-256 values above were recorded.
The SDK layout expected by the wrapper uses symlinks in
`.build-tools/android-sdk/` to the extracted tools/platform. Keep that directory
alongside the extracted JDK to rebuild. The current SDK links are absolute:

```text
.build-tools/android-sdk/build-tools/34.0.0 -> .build-tools/android-build-tools/android-14
.build-tools/android-sdk/platforms/android-34 -> .build-tools/android-platform/android-34-ext12
```

The targets above are shown relative to the repository root. If the checkout
moves, recreate those links to the extracted directories at the new location.
The wrapper expects the JDK at
`.build-tools/jdk/jdk-17.0.21.1+2/Contents/Home`.

`kiosk/site/` and `kiosk/upstream/build/` are generated and can be removed
between builds. The final APK is copied to `artifacts/smoking-kiosk.apk`.
All three locations are excluded from version control; old screenshots and
UI dumps have been removed.

## Exit and reversal

Tap anywhere to reveal **Menu** for two seconds, then tap **Menu → Android
settings**. Holding two fingers at least an inch apart
for 1.5 seconds also opens the controls. If needed, open Settings through ADB:

```sh
adb -d shell am start -a android.settings.SETTINGS
```

To return to Frameo after kiosk setup, enable it if it has been disabled,
turn off the kiosk's Home alias, and open Frameo:

```sh
adb -d shell su 0 pm enable net.frameo.frame
adb -d shell am start -n com.wesbos.homehq/.MainActivity --ez home false
adb -d shell am start -n net.frameo.frame/.ui.activities.AWaitForDeferredInitCompleted
```

The original `stay_on_while_plugged_in` setting was `0`; setup set it to `7`.
To restore that original power setting:

```sh
adb -d shell settings put global stay_on_while_plugged_in 0
```

Android, Frameo's installed APK and its app data are retained. No partition,
boot image or firmware is flashed by these steps. No backups were made, per
the user's instruction. See [device notes](../docs/device.md) for the verified
device state and remaining validation.

## Installation checks

Installation, offline rendering, automatic startup after an ADB reboot,
Settings access, and the two-second Menu behavior passed on 2026-12-06.
Detailed results and limitations are maintained in
[device notes](../docs/device.md#verified-behavior).
