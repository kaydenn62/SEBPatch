$ErrorActionPreference = 'Stop'
$manifest = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot 'manifest.json') | ConvertFrom-Json
$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) { throw 'Run as Administrator.' }
if (Get-Process -Name 'SafeExamBrowser', 'SafeExamBrowser.Client' -ErrorAction SilentlyContinue) { throw 'Close SEB first.' }
$previous = Join-Path $PSScriptRoot 'previous-patched.dll'
if ((Get-FileHash -LiteralPath $previous -Algorithm SHA256).Hash -ne $manifest.previous_sha256) { throw 'Backup invalid.' }
Copy-Item -LiteralPath $previous -Destination $manifest.target -Force
if ((Get-FileHash -LiteralPath $manifest.target -Algorithm SHA256).Hash -ne $manifest.previous_sha256) { throw 'Restore failed.' }
Write-Output 'RESTORED: previous patched DLL verified.'
