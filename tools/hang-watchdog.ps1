param(
  [string]$UserDataDir = "$env:APPDATA\Botfather2",
  [string]$ExeName = "Botfather2.exe"
)

# Hang-detection watcher for Botfather2 (t_b2bb87d9). Run as the ACTION of
# its own Windows Scheduled Task (Task Scheduler has no native "check a
# condition and act" trigger beyond its own triggers, so a periodic
# schedule calling this script IS the condition check). This is a SEPARATE
# Scheduled Task from the crash-exit watchdog in docs/WATCHDOG.md -- that
# one's "restart on failure" only fires when the Botfather2.exe process
# actually exits; this script is what detects a HANG (process still
# running, but frozen) and turns it into an exit the other watchdog can
# then restart from.
#
# How it decides "hung":
#   1. Read <UserDataDir>\hang-heartbeat.json, written by the app itself
#      (src/hangHeartbeat.js) only while Settings > Advanced > Hang
#      detection is turned ON. The file holds { ts, staleThresholdMs, pid }.
#   2. If the file doesn't exist, hang detection is OFF (or the app has
#      never run with it on) -- do nothing. This script is meant to be
#      safe to schedule unconditionally; it no-ops by itself when the
#      feature is disabled, matching the app's own "no overhead when off"
#      design.
#   3. If Botfather2.exe isn't even running, this is a crash-exit, not a
#      hang -- the OTHER watchdog (docs/WATCHDOG.md) already covers that;
#      do nothing here to avoid the two watchdogs fighting over the same
#      event.
#   4. If the process IS running but (now - ts) > staleThresholdMs, it's
#      hung: kill it. The crash-exit watchdog's "restart the task if it
#      fails" then brings it back up, since killing it makes it exit --
#      this script deliberately does NOT relaunch Botfather2 itself, to
#      avoid two independent restart paths racing each other.

$heartbeatPath = Join-Path $UserDataDir 'hang-heartbeat.json'

if (-not (Test-Path $heartbeatPath)) {
  # Hang detection is disabled (or has never been enabled) -- nothing to do.
  exit 0
}

try {
  $heartbeat = Get-Content -Raw -Path $heartbeatPath | ConvertFrom-Json
} catch {
  # A momentarily half-written file (the app writes it on its own interval)
  # -- don't act on bad data, just wait for the next scheduled run.
  exit 0
}

$process = Get-Process -Name ([System.IO.Path]::GetFileNameWithoutExtension($ExeName)) -ErrorAction SilentlyContinue
if (-not $process) {
  # Not a hang -- it's not running at all. The crash-exit watchdog owns this case.
  exit 0
}

$ageMs = [double]((Get-Date).ToUniversalTime() - [DateTimeOffset]::FromUnixTimeMilliseconds([int64]$heartbeat.ts).UtcDateTime).TotalMilliseconds
$thresholdMs = [double]$heartbeat.staleThresholdMs
if ($thresholdMs -le 0) { $thresholdMs = 60000 }

if ($ageMs -le $thresholdMs) {
  # Heartbeat is fresh -- the app is alive and not frozen.
  exit 0
}

# Stale beyond the configured threshold: treat as hung. `actionOnHang`
# ('killAndRestart' | 'alertOnly', Settings > Hang detection > "Action
# when a hang is detected") rides along in the SAME heartbeat file
# (src/hangHeartbeat.js's writeHeartbeat) -- the picker has no other way
# to reach a script the app itself cannot run once it's genuinely frozen.
# Falls back to 'killAndRestart' (appSettings.js's own default) for an
# older heartbeat file written before this field existed.
$actionOnHang = if ($heartbeat.actionOnHang) { $heartbeat.actionOnHang } else { 'killAndRestart' }

if ($actionOnHang -eq 'alertOnly') {
  Write-EventLog -LogName Application -Source 'Botfather2' -EventId 1001 -EntryType Warning `
    -Message "Botfather2 (pid $($process.Id -join ', ')) heartbeat stale by $([int]$ageMs)ms (threshold $([int]$thresholdMs)ms) -- Action is 'Alert only', NOT killing it. Switch Settings > Hang detection > Action to 'Kill and restart automatically' if you want this script to act." `
    -ErrorAction SilentlyContinue
  exit 0
}

Write-EventLog -LogName Application -Source 'Botfather2' -EventId 1001 -EntryType Warning `
  -Message "Botfather2 (pid $($process.Id -join ', ')) heartbeat stale by $([int]$ageMs)ms (threshold $([int]$thresholdMs)ms) -- killing for the crash-exit watchdog to restart." `
  -ErrorAction SilentlyContinue

foreach ($p in $process) {
  Stop-Process -Id $p.Id -Force -ErrorAction SilentlyContinue
}
