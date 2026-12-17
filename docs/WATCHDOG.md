# Auto-restart on crash: Windows Scheduled Task

Botfather2 can't restart itself if the whole app process dies -- that
structurally needs something outside the app. On Windows, the built-in way
to do this is a Scheduled Task with "restart the task if it fails" -- no
extra software needed.

## What this covers, and what it doesn't

- **Covers:** the app exiting unexpectedly -- an unhandled error, a crash,
  Windows closing it under memory pressure, or the machine rebooting (if
  you also add an "at log on" trigger). The Scheduled Task notices the
  process is gone and starts it again.
- **Doesn't cover a freeze** -- a process that's still running but stuck
  never exits, so "restart on failure" never fires. See
  [`HANG_DETECTION.md`](HANG_DETECTION.md) for that case; it's an optional
  add-on that builds on this same Scheduled Task.
- **Doesn't need to cover the game-connection engine** -- if an individual
  account's connection drops or its engine process dies, Botfather2
  reconnects it automatically on its own, with no admin action needed.
  This watchdog is only about the whole Botfather2 app window itself.

## Setting it up (Windows, a few minutes, one time)

1. Open **Task Scheduler** -> **Create Task...** (not "Create Basic Task" --
   that wizard doesn't expose the restart-on-failure option).
2. **General** tab: give it a name (e.g. "Botfather2 Watchdog"). Run it as
   your own Windows user, not SYSTEM, so the app window can actually
   appear on your desktop. Check **"Run only when user is logged on."**
3. **Triggers** tab: add **"At log on"** so it also comes back after a
   reboot. A repeating time-based trigger is optional on top of that if
   you want a periodic restart regardless of crashes, but isn't required.
4. **Actions** tab: **"Start a program"** -> point it at your installed
   `Botfather2.exe` (wherever you installed it). If you install a newer
   version later, update this path to match.
5. **Settings** tab: check **"If the task fails, restart every:"** and pick
   an interval (e.g. 1 minute), and **"Attempt to restart up to:"** a retry
   count (e.g. 3-5 times).
6. Save, then test it: start Botfather2 from the task (or let the trigger
   start it), close it via Task Manager, and confirm it reopens on its own
   within the interval you picked.

## See also

[`HANG_DETECTION.md`](HANG_DETECTION.md) -- an optional add-on that catches
a frozen-but-still-running app, which this watchdog's "restart on failure"
can't see by itself. Set this one up first.
