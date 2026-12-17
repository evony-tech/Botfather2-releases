# Optional: detect and recover from a frozen app

Follow-up to [`WATCHDOG.md`](WATCHDOG.md)'s crash-restart task, and
deliberately kept separate from it. That task's "restart on failure" only
fires when the Botfather2 process actually **exits** -- a freeze (the
process still running, but stuck) never triggers it. This optional feature
catches that case: Botfather2 touches a small file on a timer to prove it's
still alive, and a separate script kills it if that stops happening, which
the crash-restart task from `WATCHDOG.md` then notices and restarts.

This is **off by default** -- automatically killing a process that might
still be doing something is a stronger intervention than restarting one
that's already gone, so it's opt-in, with your own chosen timing.

## Turn it on in Botfather2

**Settings > Advanced > Hang detection:**

- **Enable heartbeat-based hang detection** -- off by default, turn it on.
- **Heartbeat write interval** -- how often the app proves it's alive.
  Default 15 seconds.
- **Staleness threshold** -- how long with no update before it's treated
  as frozen. Default 60 seconds (must be at least 3x the interval, or it's
  raised automatically -- a smaller gap would false-trigger on nothing
  more than normal background jitter).
- **Action when a hang is detected** -- **Kill and restart automatically**
  (recommended, works with the watchdog task below) or **Alert only**
  (logs it to the Windows Application event log but doesn't touch the
  process -- useful while you're first dialing in the timing, before
  trusting it to actually kill anything).

## Set up the watcher script (Windows, one time, admin rights needed)

Make sure [`WATCHDOG.md`](WATCHDOG.md)'s crash-restart task is set up
first -- this script only kills a frozen process, it never relaunches
Botfather2 itself; it relies entirely on that other task's "restart on
failure" to bring the app back.

1. Copy [`tools/hang-watchdog.ps1`](../tools/hang-watchdog.ps1) somewhere
   stable on the machine, e.g. next to your Botfather2 install.
2. Open **Task Scheduler** -> **Create Task...** (not "Create Basic Task").
3. **General** tab: name it (e.g. "Botfather2 Hang Detector"); run as the
   same Windows user Botfather2 runs as; **"Run only when user is logged on."**
4. **Triggers** tab: a repeating time trigger roughly matching your
   staleness threshold (e.g. every 1-2 minutes for the 60-second default --
   checking more often costs nothing, the script does nothing when
   everything's fine).
5. **Actions** tab: **"Start a program"** ->
   `powershell.exe -ExecutionPolicy Bypass -File "C:\path\to\hang-watchdog.ps1"`
6. Save. To test: let the app sit with the Settings toggle on, then
   artificially freeze it (or just wait past the threshold while it's
   doing nothing), and confirm the task kills it within one check
   interval, then confirm `WATCHDOG.md`'s task relaunches it.

## See also

[`WATCHDOG.md`](WATCHDOG.md) -- set this up first; it's what actually
brings Botfather2 back after this script kills a frozen instance.
