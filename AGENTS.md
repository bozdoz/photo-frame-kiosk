# Photo frame project

## Device

Our frame is an ALONG / Allwinner 102K running Android 6.0.1 (API 23),
WebView 106, with a 1280×800 landscape display. Home HQ is currently the
default Home app and serves bundled pages offline through WebView at
`http://127.0.0.1:8765/`. See [docs/device.md](docs/device.md) for device
measurements and setup results.

## Working rules

- Keep the existing Android OS and drivers. Data deletion or OS replacement
  requires a separate request.
- The user explicitly said **"no backup needed"** on 2026-12-06. Skip photo,
  app-data, and firmware backups for this setup; do not ask again or make
  backups a prerequisite.
- Preserve USB ADB and **Menu → Android settings** for maintenance. Tapping
  anywhere reveals Menu for two seconds; another tap resets its timer.
- Preserve kiosk signing keys in `.build-tools/signing/`. Updates to an
  installed app require its original signing key. Keep build tools and
  generated files excluded from version control.
- Keep serial numbers, MAC addresses, Wi-Fi credentials, and personal photos
  out of shared documentation and version control.
- External browser navigation requires explicit permission for the destination,
  including links and fallback tabs. Localhost and loopback are allowed.

## File structure

- `smoking.html`: editable source for the current smoking-deaths kiosk page.
- `christmas.html`: editable source for the Christmas kiosk page.
- `kiosk/`: build scripts and maintenance instructions in `README.md`;
  `upstream/` contains Home HQ source with local changes to preserve.
- `docs/device.md`: hardware details, setup history, and validation limits.
- `.build-tools/`: local toolchain and signing keys; ignored by Git.
- `kiosk/site/`, `kiosk/upstream/build/`, and `artifacts/`: generated files;
  ignored by Git. Edit page sources, not generated copies.
