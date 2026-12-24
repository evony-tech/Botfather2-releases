# Changelog

Every Botfather2 beta release (0.9.x), newest first. Downloads are on the [Releases page](https://github.com/evony-tech/Botfather2-releases/releases).

## 0.9.76 (2026-12-24)

### Fixes
- **Troop training is noticeably faster to decide now** -- the goal engine used to re-read every city's full barracks queue from the server on every single tick, even when nothing in it could have changed. It now keeps its own running picture of each barracks (seeded by the last real read, updated immediately after the bot's own training/cancel orders) and only asks the server again when something could actually be different -- the first time it looks at a city, a periodic safety re-check every 10 minutes, or once a queued batch's own predicted finish time has passed.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.75 (2026-12-23)

### New
- The engine (AmfClient) now carries its own version number, separate from the app’s. The Engines card (Settings > Advanced) flags any already-running engine whose own version is behind what a fresh one would start with as needing a restart to pick up the latest engine code -- not just when the app itself updated, since most app releases don’t touch the engine at all.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.74 (2026-12-23)

### Fixes
- Fixed a gap in 0.9.73’s Marching tab NPC-level fetch: a single empty server reply for a field could get remembered as "no level here" for the rest of the session, bringing back the exact "no level shown" problem permanently for that one target. It’s no longer remembered unless the server actually answers with something, and the NPC word no longer depends on one particular piece of that answer being present.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.73 (2026-12-23)

### Fixes
- Fixed: the Marching tab’s Target column could show a Barbarian/NPC camp as just its name and coordinates, with no level, for any march outside whatever box the Map tab had most recently been pointed at. Marching now fetches that one field’s own info in the background when it needs it, so the level shows up once that answer lands.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.72 (2026-12-22)

### New
- Scripts tab: Save As no longer has its own name field -- it saves whatever is currently typed into the Load box right next to Save.
- Scripts tab: the Load box now shows a city’s own 0-9 script positions as just their plain digit, matching NeatBot, instead of the full internal account/city label.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.71 (2026-12-22)

### New
- Settings default (hero goals): "keepheroes"/"keepcapturedheroes" now mean "keep everyone" whenever a city has neither line at all, instead of silently falling back to a built-in threshold that could still fire or release a hero. Add an explicit keepheroes/keepcapturedheroes line to any city where you want heroes fired or captured heroes released.
- Scripts tab: added Save As (a name field + button next to Save) to save the text box under a name anyone can load from any account/city, independent of that city’s own 0-9 saved slots. The Load control now also lets you type a few letters to filter, matching both named scripts and your own numbered slots.
- Marching tab: "Mission"/"Away Location" columns renamed to "Army"/"Target" (NeatBot’s own wording), and the Target cell now reads like NeatBot’s own, e.g. "Barbarian’s city NPC 5 (506,655)" for an NPC camp.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.70 (2026-12-22)

### Fixes
- Fixed: typing into the Goals or Scripts text box could silently stop working (backspace/delete still worked, but new characters did not land, and the cursor seemed to disappear) on an account with a lot of real activity. A live update unrelated to either editor was rebuilding the text box out from under an in-progress keystroke; it now leaves the text box alone while you are actively editing it.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.69 (2026-12-22)

### New
- Diagnostics: the ‘troop’ bucket in the slow-tick breakdown is now 7 (readTraining, the other reads, fort-cost reads, Wall reads, the pure planning math, runMayor, and the actual troop send) instead of one lump sum, so a slow tick finally says whether it was the real network round trips or the planning math.
- Diagnostics: when a troop goal reports “waiting on a free barracks queue slot”, the City Log now also prints what the barracks read actually held at that moment (capacity/free/idle per plot), so a live mismatch between what the bot believes and what the server’s queue really has is visible without an engine-level read.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.68 (2026-12-21)

### Fixes
- Found 0.9.67 had gone completely dark within an hour of shipping: a single account or city whose own round trip never settles (a hang, not a throw) stuck the per-account/city concurrency pools that same release added, which silently stuck the WHOLE fleet forever with nothing logged (the only top-level catch was a bare no-op). Added a generous give-up timeout around every account’s and every city’s own tick so one stuck one can never block the rest again, and the top-level catch now actually logs instead of swallowing silently.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.67 (2026-12-21)

### Fixes
- Found a second, more specific tick-pileup contributor: one account’s own cities were dispatched through a plain, uncapped Promise.all, so an account with ~10 cities could fire up to 10 simultaneous requests down its own single engine connection at once -- independent of (and apparently bigger than) the 20-account cap from 0.9.64. Capped to 3 cities in flight per account at a time, the same bounded-pool approach as the account-level cap.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.66 (2026-12-21)

### New
- Diagnostics: the slow-tick log line now breaks R.focusCity’s own time down by its ~14 sub-goal planners (war, troop, build, research, modules, heroes, npc, upkeep, valley, and more), highest first -- only with Settings > Advanced > Diagnostics on, same as every other timing added this session.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.65 (2026-12-20)

### Fixes
- Reverted 0.9.62’s "Stop always wins over Keep Alive, forever" change. Clicking Stop still fully disconnects the account and the roster row now visibly flips to a Start button right away (the real bug -- it silently kept showing Stop/online before, even though the disconnect had actually happened) -- but Keep Alive, if checked, relaunches it on its own again within a minute, same as before 0.9.62.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.64 (2026-12-20)

### Fixes
- Found the actual tick-pileup root cause by reading production’s own Diagnostics output: every account’s own engine round trip fired at the exact same instant, every tick, with no cap -- fine at a few dozen accounts, overwhelming at production’s real fleet size. Each tick now runs at most 20 accounts’ own round trips at once instead of all of them simultaneously, removing the self-inflicted contention. The 2026-12-12 single-tick-at-a-time guard is unchanged -- this caps concurrency WITHIN one tick, not how often ticks run.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.63 (2026-12-20)

### Fixes
- Collapsed 0.9.61’s separate config monitorarmy/monitorarmies keys back into one: config monitorarmy:<minutes> is now always the live-check window before an npc-attack wave lands. monitorarmy:1 is 60 seconds out, monitorarmy:0.5 is 30 seconds. There is no more plain "every pass, regardless of distance to landing" mode.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.62 (2026-12-20)

### Fixes
- The roster grid’s Stop button (and the Engines card’s per-engine Stop) now actually holds an account stopped even when Keep Alive is checked -- it used to get relaunched again within ~15 seconds, making Stop look like it did nothing. It still sends the real engine disconnect signal it always did; the only change is that Keep Alive no longer immediately undoes it.
- The account-detail window’s own titlebar power button used to be wired to "stop every account and quit Botfather2 entirely" -- surprising and dangerous from a single-account window. It now stops just that one account, disconnects it, and closes the window. The main window’s titlebar power button is unchanged.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.61 (2026-12-20)

### New
- Replaced 0.9.60’s overloaded config monitorarmy:<secs> with a separate key, config monitorarmies:<mins> (minutes, fractional allowed -- monitorarmies:0.25 is 15 seconds out), checking an npc-attack wave once right before it lands. config monitorarmy:1 goes back to meaning exactly what it always did -- every pass, no window -- so anyone already using it keeps the original behaviour unchanged.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.60 (2026-12-20)

### New
- config monitorarmy now also takes a number of seconds (e.g. monitorarmy:30): instead of checking every still-marching npc-attack wave on every pass, it waits and checks each wave exactly once, right as it is about to land (within that many seconds of its own reachTime) -- the closest live look at the moment that actually matters, not a periodic sweep.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.59 (2026-12-20)

### New
- config monitorarmy:1 now does something real (NeatBot’s own wiki said it never did) -- a live ownership re-check on every still-marching npc-attack wave, recalling it the moment the game says a real player holds the target now instead of an npc.

### Fixes
- **NPC farming could attack a real player’s city believing it was still an npc camp.** The map cache behind npc targeting refreshes each block only every 2+ hours; if a player settled a tile the cache still called an npc, nothing re-checked before the army left. Every npc attack now does a live ownership check right before it fires and refuses to send if the target is no longer an npc.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.58 (2026-12-20)

### New
- The `goalScheduler` slow-tick log now breaks `decide+act` down further into `_mapGround` (the engine map-scan for NPC/valley targeting) vs `R.focusCity` (the actual per-city decide/build/watch/comfort logic) -- narrowing WHICH half of the biggest phase actually dominates a slow tick.
- All of this per-phase tick timing is now gated behind Settings → Advanced → Diagnostics (renamed from "Slow-write diagnostics", which it still also covers) -- off by default, so nothing pays extra Date.now() calls for a slow tick unless you’ve turned it on.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.57 (2026-12-20)

### New
- Slow `goalScheduler` ticks now log a full phase breakdown -- `Goals.parseGoals()`, the per-account heroes-keepalive network call, marchWatch, decide+act (watch/comfort/build), trainingHero, and scoutWatch -- instead of just a total and the parse time. The point is finding which phase actually dominates a slow tick instead of guessing.

### Fixes
- **NPC farming was sending roughly 10-17x too few transports** for a full clear, at every level except 10 (which most goal scripts already override by hand). The old sizing used a guessed, never-verified "INFERRED" loot-per-level table; it is now a direct port of NeatBot’s own verified transport-count table and formula (level 5 at maxed Logistics now sends exactly 400 transports, matching the wiki’s own worked example, instead of 37-40).

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.56 (2026-12-20)

### New
- Settings > Advanced > Engines now has a **Force Kill** button per engine -- kills it outright with no graceful-shutdown wait, for one that has stopped answering requests entirely rather than one that is merely slow -- and relaunches whichever accounts were on it. Reachable from the AI agent / MCP side too.
- **Stray/leftover engine processes can now be cleaned up in one call** instead of one at a time, and are noticed even if they show up while the app is already running rather than only at its own startup.

### Fixes
- **Fixed the roster grid's column header drifting out of alignment with the body again** -- two separate resize watchers could race and silently undo each other's width; the header now always wins that race. Also dropped the "Actions" text label from that column -- the icons already speak for themselves.
- Stopping an account now actually confirms the engine closed the connection instead of always reporting success -- a stuck/unresponsive engine correctly reports that it did not stop, rather than silently pretending it did.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.55 (2026-12-20)

### Fixes
- **A script's `walldefense` build now uses whatever fortified space is actually free**, instead of failing outright when it is refused for asking more than fits. `walldefense tre 11000` against a city with only, say, 2,000 slots free now builds those 2,000 rather than building nothing -- matching how the scheduled goal engine (and NeatBot) have always handled the same refusal.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.54 (2026-12-19)

### Fixes
- **Fixed a crash on startup that could show 0 accounts in the roster** even though they were all still there -- a bad entry in this page's own changelog data threw an error that, unhandled, stopped the rest of the window's startup script from running at all. The same bug would also have shown a license-status error in the background. Both are now also hardened so a future data mistake here can't take the rest of the app down with it.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.53 (2026-12-19)

### Fixes
- **City state could occasionally become inconsistent, or briefly throw an error in the log, on an account with very frequent market activity.** A background update and a status read could land at the exact same instant and corrupt each other's view of a city's fields -- fixed with the same lock-and-copy pattern already used for armies, chat, and battle reports.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.52 (2026-12-19)

### New
- **Account Details → Items: teleporters are usable now.** Random Teleport offers a dropdown (default "Random", or pick a specific state); Adv Teleport and War Teleport take the coordinates you type in. A failed attempt is toasted and the box stays open to retry; a successful one updates that city's info and map the normal way.
- **Account Details → Items: more items are usable.** Civil Code and Speech Text, the 8 production buffs (Plowshares/Iron Rake, Arch Saw/Double Saw, Quarrying Tools/Adv Quarrying Tools, Blower/Blast Furnace), the three Lockboxes (only once you hold the matching key), and Crest of the Hunt / Chest of Hunt (gift items, same toast-what-you-won flow as the Aries Amulet).
- **Account Details: a "Web Login" button** opens that account's real web/Flash login in NeatFlashBrowser -- the same thing the original Botfather's roster "Login via web browser" did -- without touching its connection here.
- **AI agents: an opt-in "Also allow connections from this LAN" toggle**, alongside the existing Tailscale one, in Settings → AI agents. Off by default, asks you to confirm the risk before turning on -- any other device on your private network (not just this machine or your tailnet) could then try to connect; the bearer token is still required either way.

### Fixes
- **Feasting Hall: the Buff button now shows for a mayor hero too** -- it was only ever being drawn for an idle (non-mayor) hero, even when the mayor held the matching attribute item.
- **Roster grid no longer gains a horizontal scrollbar by default** -- columns still at their default width now shrink to fit the window the way they used to, instead of forcing an overflow; a column you've resized by hand is left alone.
- **The goals/scripts dropdown no longer closes itself while the Log panel scrolls underneath it** -- it was reacting to ANY scroll on the page, not just one that could have actually moved it.
- Added diagnostics for the "Stop takes a long time" / "Scripts box won't take keystrokes" reports (not a fix by itself, and off by default -- enable it in Settings → Advanced): slow store saves and main-process stalls are logged to slow-writes.log, included in Settings → Advanced → Diagnostics' exported zip.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.51 (2026-12-18)

### New
- **Real terrain/castle art on the main Map page** -- the full-server map now has an art/color toggle next to "Whole map", drawing actual terrain and castle art (instead of flat colored squares) when you're zoomed in enough to see it, with the usual alliance-relation coloring kept as an outline on top.

### Fixes
- **The per-account Map tab's black loading screen now shows a spinner** instead of just the word "Loading..." tucked into a button -- easier to tell something's actually happening.
- **Opening a city's Map tab should no longer take close to a minute.** The area around each of your cities is now fetched and cached automatically right after that account logs in (the same trick the original NeatBot client used), so by the time you open the Map tab it's usually already warm instead of queuing behind everything else that account is doing.
- The per-account Map tab's art/color toggle was removed -- that page is flat-color-only now; the real-art toggle moved to the main Map page instead (see above).

_Restarts the engine: accounts log in again within about a minute._

## 0.9.50 (2026-12-18)

### Fixes
- **A corrupt or empty cache file for a city could get stuck spamming an error in the logs forever and silently skip updating that city's cached data.** This was traced to production and fixed at the root: a bad cache file is now treated as if it never existed, so the real write still happens and the bad file heals itself the moment that city updates again -- nothing to clean up by hand.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.49 (2026-12-18)

### New
- **Tailscale setup, right from Settings > Advanced** -- the app already let an AI agent reach it over your own Tailscale network, but you had to set Tailscale up yourself first. Now there's a Tailscale card right there: it tells you if Tailscale isn't installed yet (with a download link), and once it is, one button starts sign-in (Google, Microsoft, GitHub or Apple -- whichever you already use) and shows your connected status and address once you're done.
- **Export Diagnostic Logs** (Settings > Advanced) -- one button bundles your recent app and engine logs, memory/CPU history, your settings and some basic info about your computer into a single zip file, ready to save and share when something needs diagnosing. Passwords, API tokens, your license key and any login credentials are blanked out first -- it's safe to hand over.

### Fixes
- **The roster grid's header row could show a strip of the wrong background color underneath it once you scrolled past the first screenful of accounts.** The header no longer scrolls with the grid at all, so this can't happen.
- **The account log window's parchment-style background and border (Classic Gold and NeatBot themes) only covered the first screenful of log lines** -- scrolling further showed a different-colored background poking out from underneath. It now covers the whole log, however long it gets.
- **The roster grid's per-row Delete button is gone** -- deleting from the grid is now a right-click away ("Delete Account(s)..."), and a new Delete Account button lives in the Edit Account window instead, so one careless click next to Edit can't remove an account by accident.
- **The "Load" dropdown on the account page's Goals and Scripts tabs could open mostly hidden below the panel**, forcing you to scroll down just to see your own saved slots. It now always opens fully visible, on top of everything else in that panel.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.48 (2026-12-18)

### New
- **Start Botfather2 when you log in** (Settings > Startup) -- adds it to your Windows or Linux login items, so it reopens on its own after a reboot without you having to launch it by hand.
- **A restart banner for scripts in progress now has a one-click Resume**, alongside the existing Review (go through accounts one at a time) and Dismiss (close the banner, resume nothing): Resume picks up every saved script right where it left off, all at once.
- **Hang detection's "Alert only" option now actually does something different from "Kill and restart automatically"** -- previously both behaved the same; Alert only now logs the stale heartbeat without killing the process, useful for checking your timing before trusting it to act.

### Fixes
- **Stopping an account from the roster grid looked like it did nothing** if Keep Alive was checked for it -- it silently relaunched the account almost immediately (Keep Alive overriding a manual Stop, by design), with no visible sign anything had happened. The roster grid's Stop button now turns into a yellow "restarting" button for that whole window, and the account's own log says plainly that Keep Alive relaunched it.
- **Using an item from the account page's Items list never said what you got** -- a toast just said "Used Aries Amulet" and the city log said "...-> ok", with the actual prize nowhere to be found. The city log now shows what was won, the same way the script `useitem` command already did.
- **Several usable items had no Use button** -- items that need to go to a city's castle inventory (Speech Text, holiday/costume items) were always sent the way a plain item is, which the game silently rejects. The account page's own Use button now routes castle items correctly, same as scripts already did.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.47 (2026-12-18)

### Fixes
- **Releasing a captured hero from the Feasting Hall didn't update the list** -- it said the release worked, but the hero stayed listed until the next full refresh. Fixed the same way an earlier release fixed the matching bug for firing a hero.
- **A script with an `if condition goto label` line could be wrongly refused** as an invalid assignment (e.g. "if ++attempts < 10 goto getDetails"), because the word "if" was briefly mistaken for a variable name before the script's real logic even looked at the line.
- **`config buildnpc` built new cities but never gave them back.** An unannounced internal floor was refusing to abandon any city on a 2-or-fewer-city account -- exactly the case of a home city plus one newly-built one. Removed; abandoning a built city now only checks what was actually asked for: no heroes inside, nothing built beyond the Town Hall and Walls, no troops besides up to 250 workers, and no more than 1 million total resources.
- **The Console theme's status-colored rows and dropdown hover now only recolor the text, not the background** -- the mayor row turns yellow, the captured-hero row turns bright red, and dropdown hover/selection turns green, all without painting a background block behind them. This also fixes every OTHER dropdown in the app (not just the theme picker) to use the same themed hover instead of the browser's own unstyled blue highlight.
- **Putting an account on holiday showed a cramped, easily-clipped per-city table.** Replaced with a single status line that always fits: what it's doing right now, and a live countdown to completion. The button that stops a holiday run partway through is now clearly labelled Cancel.
- **Canceling a running market automation job gave no sign it was working** -- it looked stuck until it finally finished. It now cancels every open order at once instead of one at a time, and shows live progress while stopping.
- **Market automation never shows as silently off after a restart** -- it still never auto-resumes (your settings are kept for when you start it again), but the account page now says so plainly instead of leaving you to notice on your own.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.46 (2026-12-12)

### Fixes
- **Fixed the real cause of the rare post-restart freeze** (0.9.44/0.9.45 were diagnostics, not the fix): the goal engine's own 10-second timer had no guard against overlapping runs, so if one run fell behind waiting on an engine reply during a mass-reconnect, the next one piled on top of it anyway -- and the one after that -- until the pileup itself froze everything. It now simply skips a run if the last one is still going, the same way the auto-start/auto-stop timer already did.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.45 (2026-12-12)

### Fixes
- **More diagnostics for the same rare restart freeze** -- 0.9.44 ruled out two suspects (both came back clean); this one checks a third.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.44 (2026-12-12)

### Fixes
- **Added diagnostics for a rare, brief freeze some restarts can still hit** (the one from 0.9.43 wasn't a full fix) -- the app now logs exactly which slow operation caused it, so the next one can be fixed directly instead of guessed at.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.43 (2026-12-12)

### Fixes
- **Fixed a restart causing a mass-relogin burst even when nothing actually crashed.** A settings file was being re-read from disk on every single account that came back online instead of being kept in memory, which could briefly freeze the whole app for several seconds at a time right after a restart with many accounts -- long enough for some connections to be treated as dropped and relogin all at once.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.42 (2026-12-12)

### Fixes
- **Fixed a crash in the market-order automation tool when an account disconnected mid-post** -- it now logs a clear "not connected" message instead of a raw error.
- **The market-order automation tool now logs clearly when a city's resting-order slots are already full**, instead of staying silent either way -- previously there was no way to tell a healthy run apart from one quietly stuck.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.41 (2026-12-11)

### Fixes
- **The engine no longer goes silent long enough for the game server to drop it.** An account with nothing to do between automation cycles was getting disconnected with no warning after a stretch of inactivity; a light background check now keeps the connection active the whole time.
- **The account Log window no longer shows raw formatting codes** on lines like the Google Sheet sync confirmation after reopening the account panel or reloading -- they render as colored text again, matching how they already looked while freshly arriving live.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.40 (2026-12-10)

### Fixes
- **Restarting the app no longer triggers a mass-disconnect storm across the fleet.** Every account that needed a fresh login on restart was firing that login at almost the exact same instant, which the game server treated as a flood and kicked; logins are now spaced out so the server never sees them as a burst.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.39 (2026-12-10)

### New
- **A new global "Connection check delay" setting (Settings > Advanced > Engines, default 360 seconds)** declares an account's connection dead and reconnects it if nothing at all comes from the server for that long, even when the underlying connection never actually closed.
- **Low-loyalty scouting:** scout reports can now flag low-loyalty targets separately, with your own threshold in Settings.
- **The Edit Account page** has a Pinned group field: remove an account from its pinned group, or move it to a different one, without leaving the page.

### Fixes
- **Auto Start now relaunches an account you stopped by hand, as long as its Keep Alive switch is on** -- previously a manual stop kept an account stopped no matter what, even with Keep Alive on.
- **The pin-to-group button** stays visible once an account is pinned instead of disappearing, shows an accent color while pinned, and its tooltip now names the group.
- **Google Sheet scout-report sync** now logs both successes and failures per account -- previously only some failures were logged, with no way to confirm a sync had worked.
- **The per-account Log panel** now renders colored/rich log lines properly instead of showing raw markup.
- **The troop and resource totals block in the log** now starts on its own line instead of running on from the previous line.
- **The Holiday button's icon** is now legible on every theme, including Classic Gold.
- **A couple of debug log-category labels (gray, dark brown)** are now legible on the dark and console themes.
- **Captured cities** are now removed from every scout-report sheet automatically, if they have rows there.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.38 (2026-12-10)

### New
- **Scout reports** can now sync to a dedicated Google Sheet for each server -- every scout, successful or failed, gets its own row (set the sheet's web app address in Settings > Communications).

### Fixes
- **Accounts should force-relogin far less often** on large fleets -- a slow-but-healthy account connection could previously get mistaken for an unreachable one after an app restart, forcing it to log back in from scratch even though nothing was actually wrong.
- **Scripts' `ScoutCoverageGaps()`** now returns a plain list of locations instead of full city details, so a script can sort it by distance from its own city and visit the closest one first.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.37 (2026-12-09)

### New
- **Whale Hunter:** when one of your own scouts finds a target with a huge resource pile or production rate, it now posts an alert to your Scout Reports channel (one per location at most once a day).
- **Defense alert messages** now include the attacker's troop numbers, whether the fight was a win or a loss, and a link to the original report.
- **Scripts** can call a new `ScoutCoverageGaps()` to list player cities on the map you don't have a recent scout report on -- a failed scout at a coordinate is tracked until a later successful scout clears it.

### Fixes
- **Boss Online alerts** are now one line instead of two, and no longer show the version number.
- **Defense alerts** no longer fire false alarms when one of your own accounts attacks or scouts another of your own accounts.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.36 (2026-12-09)

### New
- **Logs / Proxies / Settings** buttons moved from the Roster toolbar up into the main title bar, right before Power.
- **Google Sheet sync success message:** when an account's data finishes syncing, the log now shows the exact troop and resource totals that were sent, plus a colorful confirmation line.
- **Settings' Google Sheet URL field** is now full width so the whole address is visible, with a **Check** button next to it to confirm the address is reachable before saving.
- **Settings > AI Agents:** a new "Also allow connections over Tailscale" option lets the local AI-agent connection be reached over your own Tailscale address, not just from this same machine (the access token is still required).

### Fixes
- **The fleet-maintenance tab's Check button** no longer times out on large fleets -- it now checks accounts in parallel instead of one at a time.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.35 (2026-12-09)

### Fixes
- **The fleet-maintenance tab's Check/Start spinner and Cancel button** now sit in the status banner below the fields, not up in the header next to Expand Res/Check/Start/Stop.
- **The fleet-maintenance tab's Keep gold (floor) and Keep resource (floor) defaults** lowered from 10,000,000,000 to 1,000,000,000.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.34 (2026-12-08)

### New
- **Alliance-chat magic-item commands** (issue #21): type a shorthand word in alliance chat -- amp, endurance, fleetfeet, or poison/lost/plague/breakgates with coordinates or a lord name -- and any fleet account that holds the item and is authorized (Settings > Magic item use) tries to use it, then whispers you once it does.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.33 (2026-12-08)

### New
- **Monitoring tab now tracks accounts online** (changes constantly) instead of just the roster's total account count, plus the app's own CPU/memory, each engine's own CPU/memory, log file sizes, database sizes, and a running engine-crash count -- all with history, not just a live snapshot.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.32 (2026-12-08)

### New
- **Alliance rankings**: a real scan of the game's own alliance rank list, shown on the Alliances view.
- **Marching tab's Away Location** shows the level/type and coordinates (e.g. "Lvl 5 Barbarian's city (123,456)"), not just the bare name.
- **Engines card** (Settings > Advanced) shows Botfather2's own live CPU/memory in a row above the per-engine ones, same columns and refresh.
- **The fleet-maintenance tab**: live selection counts, a spinner and Cancel for Check/Start, wider inputs, clearer runway wording, a centered status banner.

### Fixes
- **Classic Gold Feasting Hall**: Promote/Fire/Persuade/Release were still white-on-gold and illegible; Demote is now a darker gold instead of orange.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.31 (2026-12-08)

### New
- **Side menu arrows**: no scrollbar -- the mouse wheel scrolls the pinned groups, a down arrow shows while more are below and an up arrow once scrolled down.
- **Scripts can call a link**: `call "http://..." {data}` fetches the script a server answers (the data goes as the link's query) and runs it, as the original bot did. Dates have `.time`, `.hours`, `.fullYear` and the rest.
- **Amounts in t and q**: trillion and quadrillion are read everywhere goals and scripts take k, m and b.
- **The log names accounts as server|lord name** instead of their email.

### Fixes
- **Closing or updating the app dropped every account** (0.9.29 and 0.9.30): the engines crashed as the app went away instead of keeping the accounts online. They now stay online across a close or an update. This update itself restarts the engines one last time.
- **Resource transfers sent half loads**: each transport was counted at its base load instead of the city's Logistics, so 100,000 transports took 500m instead of 1b. A Haunted Castle buff now also counts (125,000 transports a march).
- **keepresources refused a maximum batch** (`keepresources nc w:40m 1m 20m c`); it takes minBatch, maxBatch and a troop type as before. Goal errors on lines using %variables% say what the line read as, and a requestresources line missing its city says so.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.30 (2026-12-08)

### New
- **Chat relay stand-in**: when a server's or an alliance's boss account is offline, on holiday or not chosen, another online account (never one on holiday) relays World or Alliance chat, and the alliance's alerts, so nothing goes quiet. The log says who took over.
- **Telegram chats checked**: the shared Telegram info bot now checks every registered chat against Telegram -- real chat name, last seen, and a status (good, kicked, not a member, group deleted). The Communications dropdowns offer only chats that are good, and show who registered each one; a saved chat that went bad stays visible and flagged.
- **Side menu scrolls** when the pinned groups don't fit the window.

### Fixes
- **Communications showed the wrong Server Boss and Main Alliance** when switching servers -- the dropdown's label kept the previous server's choice. Every dropdown now shows what is actually selected.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.29 (2026-12-07)

### New
- **Back up everything / Restore everything** (Settings > Data): every database, setting, account cache and the window layout in one zip, made while your accounts keep playing -- to move Botfather2 to another computer, Windows or Linux. Logs and caches stay out, and so does the license key: a restore keeps the key of the computer it's restored on. A restore restarts Botfather2 with Auto Start off, so no account logs in until you tick it.
- **Roster Backup task**: a dated copy of the roster every day (Settings > Tasks), into a folder you pick in Settings > Data, keeping the newest 7 (or as many as you set). The Backup roster button stays.
- **Communications and Tasks** moved from the side menu into Settings tabs.
- **Chat**: Send shows "Sending…" and says why when a message didn't go out -- the game's refusal, or no answer from the account's engine in 15 seconds. Enter sends.
- **AI agents' activity** lists accounts as server|lord name.
- **Scripts** read `Config.<name>` in any capitalisation (`Config.friendsOnly` reads `-friendsonly`).

### Fixes
- **Engines no longer freeze when the app is slow to read from them**: an engine used to stop answering everything -- game heartbeats included, so the server dropped all its accounts -- whenever the app fell behind or had closed. Engine messages are now queued and written by one thread; an engine whose app stops reading for 30 seconds lets go of it and keeps its accounts online, so a restarted or updated app can pick the engines up again. The app logs when its own main loop is stuck.
- **The update banner** pushes the page down instead of covering its top line.
- **Readability**: the heroes' Buff button in the Classic Gold and Classic themes, the Logs/Proxies/Settings icons on hover in dark themes, and the Settings tabs in Classic Gold.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.28 (2026-12-07)

### New
- **Autorun scripts**: when an account logs in, every city whose saved script has a `label autorun` line starts it from that line. Settings > General > Scripts > Enable autorun scripts (on by default). A startup script (-acs) runs instead when the account or its group has one.
- **Global arguments** (Settings > General > Scripts): `-name value` switches every account gets. Scripts read any argument as `Config.name` -- the account's own extra arguments first, then its pinned group's CmdParms, then the global ones -- plus `Config.username`, `Config.password` and `Config.server`.
- **Logs, Proxies and Settings** are icon buttons at the right end of the roster's search row, freeing room in the side menu.
- **Engine stall log**: an engine that stops keeping up for 5 seconds or more writes a STALL line to its log when it starts and when it ends, with memory and load figures.

### Fixes
- **Reconnects**: only "Another user has logged into your account" waits 28-32 minutes. Any other drop reconnects in 5-20 seconds, slowing to 1-2 minutes and then 2-4 minutes if it keeps failing.
- **Market monitor**: an account runs one market scan at a time and gives up after 90 seconds, so slow scans no longer pile up inside the engine. A failed scan names the account it used.
- **NeatBot goal names** such as `npclimit` and `npctroop` are read as `npclimits` and `npctroops` instead of failing the goals.
- **New-city goals and script from your old bot folders** come in per pinned group when they differ from the main folder's, and the group Settings popup can pick them.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.27 (2026-12-07)

### New
- **Telegram chat pickers work out of the box**: Communications reads the shared Telegram info bot's chat list at startup (and on Refresh chats), so each room's dropdown lists that server's chats by name.
- **Posting without your own bot token**: a server with a blank Telegram token posts through the shared Telegram info bot to any chat that was set up with /setchat.

### Fixes
- **Notices dropdown** also lists chats set up under the older "notifications" type first.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.26 (2026-12-07)

### New
- **Pinned groups from your old bot folders**: importing from Botfather or Director puts every account that launched from its own bot folder into a pinned group named after the folder. The folder's prepend goals, append goals and startup script come in as named sets, and its CmdParms become the group's (token switches are left out). The default bot folder's goals are offered as the defaults; you're asked before anything is replaced.
- **Group settings**: the pinned-group popup has a Settings button to rename the group, pick its Prepends, Append and startup script (blank uses the defaults), and edit its CmdParms. Settings > Goals can make named Prepends and Startup scripts.
- **Startup script (-acs)**: runs in every city of the group's accounts once after each login.
- **March watchdog**: attack, transport and scout marches that land and stay, or are still marching 10 minutes past their arrival, are recalled once a minute. Reinforcements are never recalled. `config autorecall:0` or an excludelist entry leaves them alone.
- **Boss online notices**: the server boss and each alliance boss post "Server Boss Online" / "Alliance Boss Online" to the Notices room (or Defense when Notices is empty) when they log in.
- **Communications timers**: every room posts at most every N seconds, set per room: chats, notices, scout reports and account status once a minute, defense reports every 15 seconds, wheel spins every 5 minutes. Waiting posts are held in memory only and cleared once posted.
- **Telegram chat pickers**: Communications targets are dropdowns of the server's chats from the shared Telegram info bot's sheet, by chat name (with the chat id), plus Other for a Discord webhook. Refresh chats reads the sheet again; it's read at startup once the Communications module is licensed.
- **No bot token needed**: a server with a blank Telegram token posts through the shared Telegram info bot.
- **AI agents' Full control** (Settings > AI agents, off by default): agents can run any bot command or script, read and set goals, and use the app's actions on every account.

### Fixes
- **A Telegram group the bot was removed from** stops getting posts and is flagged on Communications with the date, instead of failing quietly; Save or the hourly retry picks it up again once the bot is back. A group that became a supergroup is followed to its new chat id.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.25 (2026-12-06)

### New
- **A fresh install starts with ready-made Prepends and Append goals** (existing installs keep their own).
- **`build /reset`, `research /reset` and `plan /reset`** work as in NeatBot: the earlier lines of that goal, including the prepends', are dropped and this line's targets are used instead.

### Fixes
- **Imported Flash goals and scripts** no longer read as one long line (Flash saves them with old-style line breaks), which caused dozens of goal errors per city. Cities already imported are read correctly without importing again.
- **`config keepvalleys`** is accepted (Botfather2 doesn't act on it yet, and the Goals editor says so).

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.24 (2026-12-06)

### New
- **Log pause button** (between the find and clear buttons) on Log, City Log and Reports: the view stays where it is while new lines keep coming in. Scrolling up or highlighting text pauses too; scrolling back to the bottom, clearing the selection or clicking play follows the newest lines again.

### Fixes
- **Log ✕** now empties the whole Log view, including the city and report lines shown in it, and they stay gone when the window is reopened.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.23 (2026-12-05)

### New
- **End holiday** button on an account that is on holiday: says how long the holiday has left, asks, then ends it and logs the account out and back in.
- **Proxies** opens in a window of its own.
- **Alliance > Members:** sort by any column heading.

### Fixes
- **City log reads like NeatBot's:** one "<command> - starting march to (x,y) with ..., arrival @:hh:mm:ss in ..." line per march from a script, the step-by-step detail only with the script's Debug on, and "Script stopped" at the end; at login "Goals successfully set" and "Castle Name(x,y) is a Food City"; "Gate Control: ..." when the gate opens or closes, and the War town reminder.
- **Empty lists** show their grid with the column headings instead of a line of text (Blocklist, alliance lists, marches, heroes, quests ...); an empty Reports log is a blank box.
- **Friends List / Blocklist** buttons are small icons.
- **Statistics > Alliance:** a smaller View button, and View shows the alliance's intro.
- **Log ✕** empties the account's log for good, not just until the window reopens.
- **Close all windows** has its own icon, and closes the Proxies window too.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.22 (2026-12-05)

### New
- **Close all windows** button on every window's title bar (right of the power button): closes every account window and the Logs and Wiki windows, never the main window. The accounts keep running.

### Fixes
- **Engine memory:** a city's resource changes are sent on their own instead of the whole city each time, every message is built once, and goals read the cities they already have instead of asking for all of them every 10 seconds -- far less memory churn on busy trading accounts.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.21 (2026-12-05)

### New
- **Reports page** (sidebar): every account's player-vs-player battle and scout reports in one table -- resources found or plundered, troops and forts seen, troops killed and lost, the enemy lord, alliance and city (from the Map Scan). Sort by any column, filter by server, type, lord, alliance, minimum resources or kills and days back, open a report with a click, or save the list as CSV. Fights between your own accounts are hidden unless you untick the box.
- **Reports window:** the Reports badge on an account opens the game's report boxes (Army / Other, plus the reports kept on this computer) with the opened report under the list; the account's Reports tab is the Report log only.
- **Academy:** "In progress" / "In progress (other city)" rows at the top of the research list.
- **Scripts:** `command "..."` runs any script command, its output in `$result`.
- **warrules:** one alliance-chat message per line, the embassy / gates line, and "No attacks heading to ..." once the attacks are gone.

### Fixes
- **Stored reports:** only player-vs-player battle and scout reports are kept now, with their details; the rest (transports, Barbarian fights, notices) is no longer saved, and what was saved is cleared once.
- **Next Comfort / Next Levy** also count comfort and levy done by goals and scripts, and stay when the game resends the city.
- **Mail:** line breaks in Compose / Reply / Forward and alliance mail are kept.
- **City log:** finished research the bot had no record of is reported in red, as in NeatBot.
- **Reports tab Clear** only clears the log -- it no longer deletes the game's reports.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.20 (2026-12-04)

### Fixes
- **Report log:** battle results and troops-returned lines went to System chat when the server put its clock in front of them; they go to the Report log again (troops returned also to the city's log).
- **Marching tab:** armies already out when an account logs in show at once -- before, the tab, rally-slot counts and goals saw none until a march next set out or landed.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.19 (2026-12-04)

### New
- **Bad goals are spelled out:** Apply writes every goal line that isn't understood to the City log in red -- which goal set (Prepends, Alliance prepends, City goals, Append goals), the line number, the line and why -- before NeatBot's "There were FATAL ERRORS in goals!".
- **Load default** in the account window's Prepends / Alliance prepends / Append goals editor (Settings > Goals has it too).

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.18 (2026-12-04)

### New
- **Goal variables:** `set name value` makes `%name%` read as the value in every goal line after it, as in NeatBot -- the Prepends, then the Alliance prepends, the city's own goals and the Append goals, so a city's own `set` overrides its alliance's.
- **Default buttons** on the Prepends, Alliance prepends and Append goal sets load a starting text: `set keepres ...` in the Prepends, `set rescity x,y` in the Alliance prepends (resources only ship to alliance members), and `keepresources %rescity% %keepres%` in the Append goals. Saving the example coordinates asks first.
- **Safe shipping:** resources are never sent to another account's city whose owner has more than 3x your prestige (they would be plundered), or where the game doesn't offer Transport -- from goals and scripts alike, with the reason in the log. The check is read fresh from the map and kept for 10 minutes.

### Fixes
- **City buttons:** a city with goal errors (or no goals) is a solid yellow with black text in every theme; broken gates solid orange.
- **Dark and Console themes:** the selected Goals / Script / Debug Settings, Log, Chat and Items tabs and a switched-on Debug glow instead of a solid fill.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.17 (2026-12-03)

### New
- **Account Status notifications:** a new **Account Status** target per server on the Communications page (Discord webhook or Telegram chat). It posts accounts going online, offline or stopped, and going on holiday, as one message a minute per server; an account that drops and is back within 3 minutes is not posted.

### Fixes
- **Holiday button:** cancels research in every city too, before asking the game for the holiday.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.16 (2026-12-03)

### New
- **NeatBot's layout on the account page:** the city tabs, columns, row colours and wording now follow NeatBot tab by tab -- city buttons read like `TRI(505,626)` with `*` on the capital, Resources has NeatBot's Needed and Reserved columns in its order, Troops has Total / In City / Queue / Goal / Remain / % Rem / Inward / Outward / Reinfs.
- **Troops and Fortifications:** NeatBot's names with their goal and script abbreviations -- Worker (wo) ... Catapult (cp), Trap (tra) ... Trebuchet (tre) -- and a hover card per unit with its description, costs and stats. Type 18 is called Trebuchet everywhere (`rockfall` still works in goals and scripts).
- **Extra:** incoming armies are labelled and coloured as NeatBot does: junk attack, scout bomb, attack, scout, reinforce, transport, with big and horde for large ones.
- **Buildings and Academy:** NeatBot's order, names and row colours, and the goal engine's next step (Next / Checking / Need space / Waiting).
- **Info:** NeatBot's rows in its order, adding Status (the map zone), Gates with the broken-gate countdown, Praying / Disaster Relief, Next Comfort and Next Levy. The bot's own row is now called Castle Status.
- **Heroes:** NeatBot's columns (#, Pts, Buff) and plain Promote / Demote / Fire / Recall / Persuade / Release buttons; the hero the Academy is training shows in cyan.
- **Mail:** write, reply and forward; select messages and delete them; mail the whole alliance at once.
- **Alliance and friends:** member rank changes, expel, invites and applications; add to Friends List / Blocklist from a member's row; a View card for friends; Rank, Sex and Honor columns. **Packages:** Claim, and each package's status on its row.
- **Statistics:** Alliance and City rankings with search and paging.
- **Valleys:** Build City, Build NPC and their Cancel buttons on a flat; the `buildnpc` and `cancelbuildnpc` script commands.
- **Items:** a hover card with each item's name, price and description, and Show all items. **Reports:** Unread only and Select all. **Map:** the hover card shows the flag and how you stand with the owner.
- **Info bar:** hover Reports for Army / Trade / Other and Mail for Inbox / System; the server clock.

### Fixes
- **Scripts:** an unknown goto/gosub/loop label stops the script when that line runs, as NeatBot does, instead of refusing to load it.
- **Goals:** NeatBot's warning lines for an invalid or repeated troop or farmingpolicy switch; a repeated switch is no longer silently overwritten.
- **Fortifications** tab no longer fails to open.
- A bare `buildnpc 5` line is now the script command; set the goal with `config buildnpc:5`.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.15 (2026-12-02)

### New
- **Wiki window:** the Wiki opens in its own window instead of over the roster -- the Wiki button and F1 (from any window) open it or bring it forward.
- **Wiki contents tree:** categories and subcategories down the left that open and close, like the wiki site's -- a page shows under each category it belongs to, Goals has an All Goals list, and the tree opens to the page you're reading. Drag the divider to resize it; double-click it to hide it.

### Fixes
- **Wiki:** page tags show under the title and are searchable.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.14 (2026-12-02)

### New
- **Wiki:** the NeatBot wiki inside Botfather2 -- a **Wiki** button in the nav bar with search and contents, and **Edit on GitHub** / **View on GitHub** on every page. It downloads only when the wiki has changed.
- **F1 looks it up:** highlight a word in the goals or scripts box, in chat or anywhere else and press **F1** -- the Wiki opens on it (with nothing highlighted in a goals or scripts box, it looks up the word the cursor is in).
- **AI agents** can search and read the wiki too (`wiki_search`, `wiki_read`).
- **Holiday renewals are picked up:** an account reloads itself shortly after its holiday ends, so a holiday the game renewed by itself shows as on holiday again.

### Fixes
- **Numbers:** t / b / m with two decimals for big numbers, the whole number under a million (no more k).
- **Resources:** a march's cargo comes off the sending city as soon as the march leaves, instead of 15-30 seconds later.
- **Captured cities:** both account pages update when a city changes hands (fixed in 0.9.13; a held-back update could still put the city back).
- **Console theme:** the update banner's Restart now button is readable, and the roster no longer scrolls sideways.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.13 (2026-12-02)

### Fixes
- **Captured cities:** the account details page now adds a captured city to the account that took it and removes it from the account that lost it, without a restart.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.12 (2026-12-02)

### New
- **Marching:** each army's row has a progress bar under its time left, and every column sorts by clicking its heading.
- **Items -> Buffs:** compact rows like NeatBot's, with 'More than a year' / 'More than N years' times; both columns sort by clicking their headings.
- **Chat:** lines read `<hh:mm>[lord]: message`; World is green, Beginner dark green, Alliance blue, and private messages sent to you show in pink in every channel.
- **Roster:** an account paused because another user logged in shows a yellow dot; hover it for the reconnect countdown.
- **Scripts:** with debug on, loops write their counter to the City log (Loop 2/5, Loop end).

### Fixes
- **config abandon:1** now strips the city right away (cancel queues, disband troops, destroy walls, then tax and levy if loyalty is still above 0); comfort, tax changes, troop training and wall building stop in that city while it runs.
- **Resources -> Incoming** counts transports between your own cities, and shows incoming gold.
- After **resetgoals** or **loadgoals**, the City log no longer says the account-wide goals are running.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.11 (2026-11-29)

### New
- **Botfather2 is the AI agents' one front door:** agents connect to the app's MCP (Settings -> Advanced) at one fixed address for the whole fleet, and the app passes each call on to the engine that hosts the account. New **get_events** tool: what the accounts have been doing since the app started (chat, logins, disconnects, updates), kept in memory only.
- **City buttons** on the account page run left to right by city id, highest first, and the highest-id city opens by default.
- **Incoming attacks:** a city's button blinks with a red overlay while a hostile army is on its way to it.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.10 (2026-11-28)

### New
- **The engine is now an MCP server:** Botfather2 drives every engine it starts over MCP (logins, every account action, events), and AI agents can connect to a running engine directly on this computer, with a token. Agents are held to each account's AI permission switches; reads are always allowed and every agent call is logged.
- Engines started by an older version keep working as they are: they are re-attached without logging anything out, and the new connection is used from the next time an engine starts.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.9 (2026-11-28)

### New
- **Market history takes far less disk:** every price snapshot is kept for the last hour, one a minute back to 24 hours, one an hour back to 7 days, and after that each day's high and low. The first cleanup shrinks a server's market file from hundreds of MB to a few MB.
- **Trading numbers are no longer saved to disk:** open orders, fills and purchases are kept in memory from when the app starts (24h Activity and your own trades on the price chart). The old saved trade history is removed. Restarting the app starts the counts again.
- **Trade reports are never saved** in the local report store; an account's **Delete trading reports** alone decides whether they are deleted from the game.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.8 (2026-11-28)

### New
- **Reports are handled the way NeatBot handles them:** each new report is read (marked read in the game); returning troops', transport, reinforcement and construction reports are deleted, and won NPC and valley attacks too unless a `keepreports` goal line keeps them (by item or troop loss); everything else stays. Kept army reports go to the Report Log in NeatBot's words (`ATT`, `DEFENSE`, `BACK`, `WON ITEM: ...`, `... TROOP LOSS`) -- click a line to open the report.
- **Every report is saved on this computer first**, before anything is deleted from the game, and kept 30 days (Settings → Logs). **Reports → Saved** lists them with filters (box, kind, city, coordinates, player, alliance, text, dates) and opens any of them.
- **NeatBot's report settings** on Settings → Logs: Show alliance war reports (checked every 5 minutes), Suppress trading messages, Suppress NPC/valley attack messages, Suppress use amulet messages. Trade reports are deleted only for accounts with **Delete trading reports** on.
- **More of NeatBot's log lines:** builds, research, troops, walls, food, tax, heroes, quests, trades, transfers, NPC and war attacks, and `Reconnect in 31m:15 (at <time>)`.
- **Goals and scripts closer to NeatBot:** build lines run in NeatBot's order (the first line that can act goes; one that can't be placed waits), `t`/`%` amounts, `keepreports`, `resourcetype`, `config autobuild`/`autoresearch`; scripts get `GetChat()`, `xml()`'s E4X methods, and commands `quickmail`, `readmail`, `searchplayers`, `reject`, `relations`, `oldwho`, `servertimeadjust`, `boot`/`kick`.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.7 (2026-11-26)

### New
- **Scripts run the way NeatBot runs them:** `%name%` is filled in once when the script loads, from the `set` lines above it; `print` is `echo`; `$error` is only set when a command fails, starts empty inside a function and comes back after it; a function's variables are its own; calls nest up to 40 deep; `sleep @HHMMSS` works; `json_encode`'s extra arguments leave keys out; lists have NeatBot's `getItemAt`, `contains`, `addItem`, `addItemAt`, `removeItemAt`, `removeAll`, `setItemAt` and `getItemIndex`.
- **Log lines in NeatBot's words:** `Upgrade Sawmill:7 at position 1004 to level 8`, `Research Agriculture to level 5`, `TROOPS: Queued archer:30`; a refusal is its own line (`castle.upgradeBuilding error (-1): ...`); and when the work is done, `Completed upgrading of Sawmill:7 at position 1004 to level 8` / `Completed research of Agriculture to level 5` (or `Cancelled ...`).
- **Incoming attacks** are written in the attacked city's log, red, as NeatBot does: `ATTACK by: <lord>@<alliance> from <city>(x,y) with catapult:6666 in 01m:47 @ 7:51:06 PM, 8 waves`, then each wave of 1000+ troops, repeated every 1-2 minutes while they are on their way.
- **Reports → Report Log:** a running log of the account's army reports (`DEFENSE Plunder Reports, from 8(658,340) to 6(657,340)`, green) and battle results, also shown in the account's Log; **Mailbox** is the report browser as before.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.6 (2026-11-26)

### New
- **The Log and City Log look and work like NeatBot's:** every city's lines also show in the account's Log after a red `(City) - `, the account's own after a blue `(Account) - `; each line in its log category's colour, errors red, `HH:MM:SS` stamps in NeatBot's teal.
- **Holiday waits for every march to come home**, however long that takes (it used to give up after 30 minutes), then clears the cities again and goes on holiday. Problems -- the game refusing with nothing out, a wait past 2 hours, giving up after a day -- are said in **alliance chat**, or posted to the server's **Notices** target (Communications page) when the account has no alliance.
- **Settings → About** has the version, a **Check for updates now** button, what Botfather2 does, the license modules, where your data is kept, and this changelog.
- **Request pacing** moved into the **Engines** card (Settings → Advanced).
- The gold theme is now called **Classic Gold** (nothing else changes).

### Fixes
- **The main window no longer goes blank** on a busy market: it was sent every city's full state over 100 times a second (about 20 MB/s) and crashed, again and again after each reload. Each city now reaches the windows at most once a second; goals and scripts still see every update.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.5 (2026-11-26)

### New
- **Holiday button** (account page, was Prepare for Holiday): one click pauses the account, recalls every march and cancels queues and trades in every city, then puts the account on holiday for 2 days, renewing until the coins run out. While the game still refuses (marches on their way home), it clears again and retries every minute for up to 30 minutes.
- **Feasting Hall** looks like NeatBot's: rows colored by the hero's status, and a **Recall** button for heroes out marching or defending.

### Fixes
- The console's `holiday` command works (it always said "the account's player id is not known"). `holiday` alone is 2 days, renewing; add a number for more days, or `/once` not to renew.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.4 (2026-11-25)

### New
- **Logging works like NeatBot:** one list of NeatBot's log categories, switched per city in its Debug panel (the ladybug), with per-account and fleet-wide defaults. A kind of line that's off isn't logged anywhere. Errors, warnings and connection lines always show.
- **Goal set names:** the goals every account runs first are **Prepends**; each alliance's own set is **Alliance prepends**.
- **Goal editor:** a little smaller; clicking outside it cancels (asking first if you changed something).

### Fixes
- **Windows: no separate .NET install needed.** The engine carries its own runtime; without .NET 8, earlier versions showed "Throttled. Launching in 0:00" and never started an account.

_Restarts the engine: accounts log in again within about a minute._

## 0.9.3 (2026-11-25)

### New
- **NeatBot's own icons** on the account page: green pause / red play, refresh, settings and the city toolbar.
- **Big goal editor** with line numbers (Ctrl+S saves, Esc cancels), and **Current goals**: everything a city runs, in order, plus any goals a script loaded.
- Stopping an account by hand, and switching Keep Alive or Autopilot, show in its log.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.2 (2026-11-25)

### Fixes
- **Even less disk writing:** the roster is saved at most once a minute (and always when you quit or back it up).

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.1 (2026-11-25)

### Fixes
- **Much less disk writing:** the roster is no longer rewritten in full on every change.

_Restarts only the app window; accounts on a detached engine stay online._

## 0.9.0 (2026-11-25)

### New
- **The first beta.** All of Botfather2's planned features are in, tested on real fleets before 1.0.0.
- **Accounts per engine** (Settings → Advanced → Engines): 1 to 250 (25 by default), with this computer's memory and CPU and roughly how many more accounts would fit.

### Fixes
- Much less disk writing and CPU while the market is busy: each city's cache file is saved at most every 10 seconds.

_Restarts the engine: accounts log in again within about a minute._
