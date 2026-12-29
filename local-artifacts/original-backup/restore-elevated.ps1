$ErrorActionPreference = 'Stop'
$manifest = Get-Content -Raw -LiteralPath (Join-Path $PSScriptRoot 'manifest.json') | ConvertFrom-Json
$admin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $admin) { throw 'Run this script as Administrator.' }
if (Get-Process -Name 'SafeExamBrowser', 'SafeExamBrowser.Client' -ErrorAction SilentlyContinue) {
    throw 'Close Safe Exam Browser before restoring.'
}
foreach ($file in $manifest.files) {
    $backup = Join-Path $PSScriptRoot $file.name
    if ((Get-FileHash -LiteralPath $backup -Algorithm SHA256).Hash -ne $file.original_sha256) {
        throw "Backup invalid: $($file.name)"
    }
}
foreach ($file in $manifest.files) {
    $backup = Join-Path $PSScriptRoot $file.name
    $target = Join-Path $manifest.source $file.name
    Copy-Item -LiteralPath $backup -Destination $target -Force
    if ((Get-FileHash -LiteralPath $target -Algorithm SHA256).Hash -ne $file.original_sha256) {
        throw "Restore verification failed: $($file.name)"
    }
}
Write-Output 'RESTORED: five original files verified.'
