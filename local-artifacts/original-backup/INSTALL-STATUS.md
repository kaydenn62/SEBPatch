# SEBPatch installation status

- Installed patch release: v1.10.1, for Safe Exam Browser 3.10.3.960 (x64).
- Five SEB application files were replaced and their SHA-256 hashes matched the staged patch files.
- Original copies and their hashes are recorded in `manifest.json` in this folder.
- The optional third-party root certificate was not installed.
- The patcher GUI was not run; its x64 application files were extracted from the release executable and copied with an elevated PowerShell script.
- No exam session or SEB launch was performed as part of installation.

After the first trial, `SafeExamBrowser.Configuration.dll` was replaced by a locally built fix. See `../SEBPatch-fixed-2026-12-28/INSTALL-STATUS.md` for its status and a restore script for the previous patched DLL.

To restore the original files, close Safe Exam Browser, open PowerShell as Administrator, and run `restore-elevated.ps1` from this folder.
