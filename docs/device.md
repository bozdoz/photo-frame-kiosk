# Our Frameo 102K

Measurements and installation results below were collected on 2026-12-06.
They describe this unit, not every frame sold as a 102K. They have not been
remeasured as part of repository cleanup.

## Device identity

| Field | Observation |
| --- | --- |
| Rear label | Shenzhen Kejinming, model 102K, rated 5 V / 2 A, as recorded in the USB-startup chat |
| ADB identity | ALONG / Allwinner 102K; Android model `Digital Photo Frame` |
| Firmware/build | `102K-MS33-HK9365-frameo_V1.29.13_NOPMU_20260113` |
| Build fingerprint | `Allwinner/astar_xr819/astar-xr819:6.0.1/MOB30R/20260113:eng/test-keys` |
| SoC/platform | Allwinner A33; platform `astar`, hardware `sun8i`, board `exdroid` |
| Android | 6.0.1 / API 23 |
| CPU ABIs | `armeabi-v7a,armeabi` |
| WebView | `com.android.webview` 106.0.5249.126 |
| Vendor app | `net.frameo.frame` v1.29.13; About showed build 60080 |
| Display | 1280×800 landscape, density 160 |
| Storage | `mmcblk0` reported 30,535,680 KiB, with partitions and boot0/boot1 devices; nominal 32 GB MMC storage |
| Access | USB ADB shell UID 2000; existing `su 0 id` returned UID 0 |
| Mac ADB | Android platform-tools 37.0.3 at `/opt/homebrew/bin/adb` |

The rear-label manufacturer initially suggested a Rockchip variant. Live ADB
identified Allwinner instead; the full build and fingerprint match the
[upstream Allwinner 102K report](https://github.com/wesbos/photo-frame-dashboard/blob/main/docs/frameo-102k-a33.md).
The earlier aiMore PF1007 discussion concerned a different candidate.

Port inventory, adapter rating, USB VID/PID, detailed partition starts/names,
and storage media identity were not recorded. Partition mapping is not needed
to maintain the kiosk. The frame's input rating does not establish USB-only
power reliability.

## Completed setup

- Built Home HQ v1.2 (`com.wesbos.homehq`) with `christmas.html` bundled as
  `assets/site/index.html`. WebView intercepts `http://127.0.0.1:8765/` and
  answers from APK assets; there is no HTTP server on the frame or Mac.
- Installed the APK, enabled its Home alias, and selected **Home HQ → Always**.
  Android saved the choice with `always="true"`.
- Enabled the optional Menu button and changed it to appear after a tap for
  two seconds. Another tap restarts the timer. Opening controls or leaving
  the kiosk hides the button; the controls dialog stays open until dismissed.
- Changed `stay_on_while_plugged_in` from `0` to `7` after an idle-power-off
  report. `screen_off_timeout` was already `2147483647` and was left unchanged.
  The kiosk also uses Android's keep-screen-on window flag.
- Retained Android, Frameo, updater, factory apps, and existing app data.
  No wipe, firmware write, root exploit, boot patch, accessibility-service
  grant, or network ADB setup was performed. SystemUI was already disabled
  before installation and was left in that state.
- Skipped photo, app-data, and firmware backups at the user's explicit request.
  Brightness and timezone were unchanged.

Installed Menu-update APK: `artifacts/christmas-kiosk.apk`, SHA-256
`6d2d8a4ac013339529f786c346417cbb998ad5442a1567155097dc2de1c1c7ab`.
This identifies that build; later rebuilds can have a different APK hash.

## Verified behavior

| Check | Result on 2026-12-06 |
| --- | --- |
| Browser preview | Typing animation worked; both lines fit at 1280×800; no preview browser warnings/errors logged |
| Installation | APK installed; bundled HTML matched `christmas.html` byte-for-byte |
| Frame rendering | Partial and full typed greetings rendered at 1280×800 |
| Offline operation | Greeting worked with Wi-Fi disconnected |
| Maintenance | Revealed Menu opened controls and Android Settings; Home returned to the kiosk through ADB |
| Menu update | Rebuilt, signature-verified, and installed with the same key; screenshots showed hidden, revealed, timeout-hidden, and timer-reset states |
| ADB reboot | Boot completed in approximately 33 seconds and resumed `com.wesbos.homehq/.Home`; greeting appeared automatically |
| After reboot | USB ADB remained available, Wi-Fi was disconnected, display power was ON, keep-awake setting remained `7` |

WebView logs contained two `EGL_BAD_ATTRIBUTE` graphics messages and a missing
optional favicon. Rendering and animation worked; no application crash was
observed during these checks.

These results were reviewed from the project chats **Document photo frame
setup steps**, **Start frame with USB-C connected**, and **Check frame power
requirements**. Earlier diagnostic screenshots and UI dumps were removed in
the repository cleanup; they are not retained evidence files here.

## Changes on 2026-12-07

- Removed Wi-Fi controls, connectivity monitoring, captive-portal probes,
  network-time recovery, network retries, and Internet/network-state
  permissions from the kiosk source. Only bundled page URLs are accepted.
  The APK built and its signature verified; its bundled HTML matched the
  source. These changes were subsequently installed with the smoking-deaths
  kiosk described below.
- Set `screen_brightness` from `204` to `64` over USB ADB at the user's
  requested 25%. The firmware clamps the active backlight to `75` out of
  `255` (about 29%), confirmed by `dumpsys display`.
- Confirmed Android's brightness dialog belongs to the disabled SystemUI
  package. Launching `android.intent.action.SHOW_BRIGHTNESS_DIALOG` failed
  to resolve while SystemUI was disabled. SystemUI remains disabled.

## Smoking-deaths kiosk update on 2026-12-07

- Built `smoking.html` with `bash kiosk/build-smoking.sh` and installed
  `artifacts/smoking-kiosk.apk` as an update to Home HQ using the existing
  signing key. The APK signature verified and bundled HTML matched the source.
- Confirmed Home HQ remains the saved preferred Home app and Home opens it.
- Verified the counter rendered at 1280×800, tap revealed Menu, and
  **Menu → Android settings** opened `com.android.settings/.Settings`.
- Found the device clock had reset to January 2025. Synchronized it to the
  Mac through Android's alarm service; the existing timezone was preserved.
  The offline counter depends on the device retaining the correct time.
- Reboot verification is pending: after the requested ADB reboot, USB
  disconnected and had not reappeared during the check. Automatic startup
  of this build and clock retention across reboot are not yet verified.
- APK SHA-256:
  `64fd9495f5a00a0ab08ca8cafce11274a5252a21896481084fd6e136468718ff`.

## Remaining checks and maintenance

- Test cold startup and power-loss recovery using the standalone power
  adapter with no connected Mac.
- Test extended unattended operation. The keep-awake changes do not establish
  that vendor shutdown schedules or physical power issues are resolved.

USB connection failures were resolved before installation. The final working
cable arrangement was not recorded; do not turn another owner's A-to-C or
DC-unplugging workaround into a requirement for this unit. Start diagnostics
with `adb devices -l` and macOS USB enumeration. A sandbox error starting ADB's
server socket is not evidence that the frame is disconnected.

See [../kiosk/README.md](../kiosk/README.md) for updating the page, reaching
Settings, restoring Frameo, and reversing the keep-awake setting.
