# Changelog

## 1.0.2

- The installer shows a few short lines instead of all of Termux's output
- Auto Delta Key starts again on devices where it couldn't find Chromium
- The rejoiner recognizes Delta's new key screen, the one with **Receive Key**
- The menu shows that **Start Auto Rejoin** also gets Delta keys
- Auto Delta Key creates the key when the tasks are already done, instead of timing out
- Roblox no longer restarts after a new key because Delta's editor covers its logo
- Termux uses its main download server instead of a random one, unless you already picked one

## 1.0.1

- **Got Delta key** shows in the log, Discord and dashboards only once Delta accepts the key

## 1.0.0

Moved to a fresh repo. **Reinstall once** with the install commands in the [README](README.md#install). After that, type `looni` to update or uninstall. Your settings are kept.

### New

- Works on rooted phones (Magisk, KernelSU or APatch), not only emulators and cloud phones
- The game's normal link works too, not only private servers
- Every menu says when there's an update
- View Log saves a copy in `Download/looniRejoiner` with links, keys and party codes hidden, safe to send when you need help
- One Discord menu for the webhook, daily summary, update speed and pings
- Settings opens by itself the first time on a device

### Rejoining

- Restarts Roblox when Delta doesn't load, up to 3 times
- Closes Roblox's upgrade popup on any screen size, and stops with a message when the new version is needed
- Waits for a server link instead of opening Roblox without one
- On phones: turns the screen back on, gets past a swipe lock and stops battery saving from closing Termux
- Devices that aren't MuMu are named after their phone model

### Parties

- The leader picks the server link when making a party
- Leaving a party while waiting for the leader stops rejoining and says so
- The party ends when the leader picks **Disband Party**

### Get Delta Key

- Waits until the whole key is typed before pressing Continue
- Presses Get key again when no key page opens within 20 seconds
- Works with any Chromium-based browser, not only Chrome

### PC dashboard

- Rejoin works on accounts marked banned, in case they got unbanned
- New Needs Update status
- More time to enter a key
- Update button removed, use `looni` instead

### Fixes

- Two accounts saving settings at the same moment no longer lose changes
- The menu asks again when input is missing or mistyped
