$ErrorActionPreference = "Stop"

$git = "C:\Program Files\Git\cmd\git.exe"
$message = if ($args.Count -gt 0) { $args -join " " } else { "update $(Get-Date -Format 'yyyy-MM-dd HH:mm')" }

& $git add .

$changes = & $git status --short
if (-not $changes) {
    Write-Host "No changes to upload."
    exit 0
}

& $git commit -m $message
& $git push

Write-Host "Uploaded to GitHub."
