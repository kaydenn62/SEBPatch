# SEBPatch configuration fix

- Base patch: SEBPatch v1.10.1 for SEB 3.10.3.960 (x64).
- Source branch: `fix/seb-config-kiosk` in the local `outputs/SEBPatch` repository.
- The modified `SafeExamBrowser.Configuration.dll` was built from that source and installed. The installed SHA-256 matched `manifest.json` after copying.
- The build completed with five unused-variable warnings and no errors.
- At 2026-12-28 23:33:48 local time, a new SEB runtime log reported `Initializing kiosk mode 'None'`; Windows Explorer remained running.
- The user confirmed that Windows/Alt+Tab, copy and paste, and right-click worked in that SEB session.
- The optional third-party root certificate was not installed.

`previous-patched.dll` is the SEBPatch v1.10.1 configuration DLL that was installed before this fix. Run `restore-previous.ps1` as Administrator after closing SEB to return to that version. The original official SEB files are in `../SEBPatch-originals-2026-12-28/`.
