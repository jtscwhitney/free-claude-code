# Idempotent: add this folder (scripts/) to User PATH so fcc.cmd / fcc-noprompt.cmd work without loading $PROFILE.
$scriptsDir = $PSScriptRoot
$current = [Environment]::GetEnvironmentVariable("Path", "User")
$parts = if ($current) { @($current -split ';' | Where-Object { $_ -ne '' }) } else { @() }
if ($parts -contains $scriptsDir) {
    Write-Host "Already on User PATH: $scriptsDir"
    exit 0
}
$newPath = if ($current) { ($current.TrimEnd(';') + ';' + $scriptsDir) } else { $scriptsDir }
[Environment]::SetEnvironmentVariable("Path", $newPath, "User")
Write-Host "Added to User PATH: $scriptsDir"
Write-Host "Open a new terminal for PATH to apply."
