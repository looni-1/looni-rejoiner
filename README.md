# Looni Rejoiner

Roblox auto-rejoiner for rooted Android emulators and cloud phones, with parties that keep you and your friends in the same server. It runs inside Termux.

## Parties: rejoin together with your friends

Most rejoiners only look after the accounts on one PC. If your friend disconnects, yours have no idea, and you can end up in different servers.

A party connects your rejoiner to your friends' rejoiners on other PCs. When someone drops, the others rejoin too, and with one shared server link you all end up back together.

- **One short code:** make a party, send the code (like `K7M2-QX4P`) to your friends, and they type it in. No account, nothing to host, no cost
- **Everyone follows in seconds:** the others hear about a drop within a few seconds. You choose whether everyone follows one main account or anyone who drops
- **One server for everybody:** the leader sets one private server link and all accounts join it. Change it, and everyone in game moves to the new server
- **See who's in:** the dashboard lists everyone's accounts by name, who is in game, who is offline and when they last dropped
- **The leader is in charge:** lock the party, kick people, or make someone else leader
- **Fewer false alarms:** if a friend's PC goes silent, the rejoiner checks twice before it moves anyone
- **Private:** the party only gets your name, your Roblox usernames, whether they're in game and when they last dropped. Never your password, cookie or your own server link

To start: everyone installs the rejoiner, one person opens option 3 and picks **Make a Party**, and the others pick **Join a Party**. Then everyone starts follow mode (option 2). The first one picks who is in the group, the rest use the same group. [More about parties](#parties)

Playing alone? Everything below works without a party, and follow mode also works between your own accounts.

## Before you start

Tested on MuMu Player. Cloud phone support is new and hasn't been tested on a real one yet, so run option 8 (Check Setup) there first.
It watches the Roblox app's own log on the device and rejoins your private server when something goes wrong.
It never asks for your Roblox cookie or password.

## What it does

- Rejoins when Roblox crashes or closes, you get kicked or disconnected, you land back on the home menu, loading gets stuck, the app stops responding, or the screen freezes
- Rejoins if you land in a different place than your link
- Follow mode: pick a group of accounts. When the main account drops, the rest rejoin too, or everyone rejoins when any of them drops
- [Parties](#parties): follow mode with your friends on other PCs, with one short code
- Restarts Roblox before it runs out of memory, and on a schedule if you want (every N hours in game)
- Stops and pings you on Discord if you get banned
- Waits for the internet to come back before rejoining
- Slows down when an account keeps failing (15 seconds up to 10 minutes between tries) and pings you after 3 fails in a row, at most once every 3 hours per account. A fail is a join that didn't load or lasted under 2 minutes
- Watches every installed Roblox app on the device, also renamed clones, each with its own link if you want
- Live dashboard: CPU and RAM, one row per package with username, status and time since the last restart, plus the latest log lines
- Pause from the dashboard to play by hand, then resume
- Discord webhook: one status embed per device that is edited in place, with a screenshot, so several devices can share one channel. It shows CPU, RAM and uptime, then for each account the current session, total time with % in game, and rejoins for this run and in total (one short line each with more than 3 accounts). Totals are kept when the rejoiner restarts. It also shows when it is paused or was stopped from the dashboard
- Daily summary on Discord: time in game, rejoins, longest session and why it rejoined
- [Dashboard on your PC](#dashboard-on-your-pc): every MuMu instance on one page, with buttons to pause, rejoin, update and stop
- Updates itself from this repo (menu option 10), also all instances on the PC at once, and the dashboard tells you when there's a new version
- Copies your setup to a new instance with a short code
- Keeps running after Termux is closed, and the dashboard opens by itself when you open Termux again

## Requirements

- An emulator or cloud phone with root for Termux (see [Root](#root)). Without root, Android doesn't let one app watch or restart another
- [Termux](https://github.com/termux/termux-app/releases), which needs Android 7 or newer. Download the file ending in `universal.apk` and install it on the device

## Install

In Termux:

```sh
pkg upgrade -y && pkg install -y python android-tools
curl -fL -o $PREFIX/bin/rejoin https://raw.githubusercontent.com/looni-1/looni-rejoiner/main/rejoin.py
curl -fL -o $PREFIX/bin/rootsh https://raw.githubusercontent.com/looni-1/looni-rejoiner/main/rootsh
chmod +x $PREFIX/bin/rejoin $PREFIX/bin/rootsh
```

Then set up [root](#root), and run `rejoin` to start.

If you installed it on or before December 22, 2026 and option 10 says `Update failed`, run these commands again once. Your settings are kept.

## Root

The rejoiner needs root to read Roblox's log and restart it.

### MuMu Player

Set this up once on each instance:

1. In MuMu, open **Settings** (top right), go to the **Device** tab, turn on **Root** and restart the instance.
2. MuMu's root on Android 15 is **KernelSU**, and MuMu installs the KernelSU app for you when root is turned on. KernelSU only gives root to the apps you allow, and it never shows an "allow" popup, so Termux can't use `su` until you allow it. Open the **KernelSU** app, go to the **Superuser** tab, tap **Termux** and turn on **Superuser**. This is saved and survives restarts.
3. In Termux, run `su -c id`. It should print `uid=0(root)`.

On an Android 12 instance there is no KernelSU app. If Android asks whether Termux may use root, allow it.

**If `su` doesn't work:** the rejoiner falls back to `rootsh`, which gets root through the emulator's own ADB. Turn on **ADB debug: Enable local connection** (Device Settings > Developer options), then run `rootsh id`. The first run may show an "Allow USB debugging?" prompt in Android. Tick "Always allow" and tap Allow. It should print `uid=0(root)`.

### Cloud phones

1. Turn on root in the cloud phone's own settings or toolbox. Many have a switch for it, some only on certain plans. If you can choose apps, allow **Termux**
2. Install the rejoiner, run `rejoin` and open option 8 (**Check Setup**). It shows what works on that device: root, Roblox and its log, screenshots, the autoexecute folder and more
3. If **Roblox log** fails while you're in a game, rejoining can't work on that phone. If **Screenshots** fails, turn off the freeze check in Settings

Cloud phones don't share a folder, so use a [party](#parties) for follow mode between them.

With several Roblox apps on one device, keep them all visible (floating or split windows). A covered Roblox gets disconnected.

## Use

```sh
rejoin
```

1. Option 1: start. The first time, it asks for your private server or share link. The dashboard opens
2. Option 5 changes the link. With more than one Roblox app you can pick one account or all
3. Option 6 (optional): set a Discord webhook, device name, minutes between updates and your Discord user ID for pings (bans and repeated fails). Press Enter to keep what's already set. Type `off` to turn it off

On the dashboard, press **1** to stop, **2** to pause or resume, **3** for the menu (rejoining keeps going), **4** to change mode, or **5** to show the party code (no Enter needed). While it runs, menu option 4 opens the dashboard again. Resuming rejoins your server.

Roblox disconnects when another app covers it for too long (about 25 seconds in testing), so while it runs the rejoiner brings Roblox back to the front after about 15 seconds in Termux. Pause first if you need longer.

If you close Termux while it runs, the dashboard opens by itself the next time you open Termux. When it isn't running you get the normal prompt. This is set up the first time you start it. To turn it off, delete `$PREFIX/etc/profile.d/rejoin.sh` (starting adds it again).

Option 7 shows your settings and lets you switch the **freeze check** on or off. It takes a screenshot every 30 seconds and compares it to the last one. If nothing on screen changed for 3 minutes, it restarts Roblox. Turn it off if your script shows a still or blank screen. The switch works right away.

**Start after reboot** is there too, off by default. It starts the rejoiner by itself when the device boots, in the mode you used last, without opening Termux. It needs KernelSU (MuMu on Android 15 with root turned on), Magisk or APatch. The emulator or cloud phone still has to start by itself.

Option 7 also has the **scheduled restart** (every N hours in game, off by default), the **daily summary**, **copy setup** and **clear all settings**, which also stops the rejoiner and leaves the party.

**Daily summary** posts one message per device after midnight (the device's own clock), with how much of the day each account was in game, the rejoins and why they happened. It's on by default and needs a webhook. Time spent paused doesn't count against you. If the rejoiner was off at midnight, it posts the next time it starts.

**Copy setup** saves you from typing everything again on a new MuMu instance on the same PC. Install the rejoiner there and set up [root](#root) first, then:

1. On the instance that works, open option 7, pick **Copy setup** and press Enter. It shows a code
2. On the new one, open the same thing and type the code

It copies the server link, webhook, ping and settings, and asks for a new device name. It doesn't copy the party, so join that yourself. The copy is encrypted with the code and is deleted when you press Enter on the first instance.

Settings are saved in `~/.rejoin.json` and apply from the next rejoin. The log is `~/rejoin.log`.

Option 10 downloads the newest version from this repo and checks that it works on your device before it replaces the old one. Then it offers to restart the rejoiner, and to update the other MuMu instances on the same PC. Restarting also restarts Roblox. While it runs, it looks for a new version every 6 hours and shows a line on the dashboard when there is one. It never updates by itself.

Coming from a version without the PC dashboard: this once, use option 10 on every instance, then stop each one and start it again.

`rejoin check` is the same as option 8. `rejoin test` runs the self-check.

### Dashboard on your PC

A page in your browser that shows every MuMu instance on this PC: who is in game and for how long, today's % in game and rejoins, CPU and RAM, the log, recent rejoins and your party. You can pause, rejoin, update or stop one instance, and pause, rejoin or update all of them.

To get it, open **PowerShell** on your PC (not Termux) and paste this. It puts **Looni Dashboard** on your desktop:

```powershell
iwr -UseBasicParsing https://raw.githubusercontent.com/looni-1/looni-rejoiner/main/dashboard.bat -OutFile "$([Environment]::GetFolderPath('Desktop'))\Looni Dashboard.bat"
```

Double-click it. A small window opens and the page opens at `http://localhost:4488`. Keep that window open while you use the page. Closing it only closes the dashboard, rejoining keeps going. To update the dashboard itself, close its window, run the command again and open it from your desktop.

- **Update all** goes one instance at a time and waits until it's back in game before the next one. If one fails, it stops there
- **Stop** can only be undone in Termux. For a break, use **Pause**
- An instance that says **No answer** was just stopped or is on a version from before the dashboard. Update it once with option 10, then stop and start it

It works on Windows with MuMu, through the folder MuMu shares with the PC. The page only opens on your own PC. While it's open, each instance writes its status and the last lines of its log to that folder about every 5 seconds, and removes them again after you close it. The dashboard never writes your links, webhook or party code there. Other apps in your instances can also use that folder, so in theory they could press the same buttons.

### Follow mode

Option 2 starts the rejoiner in follow mode and opens the same dashboard. The first time, you set up a group:

1. **Who is in the group:** pick accounts from a numbered list, or press Enter for everyone. They can be in the same MuMu instance or in different ones
2. **Who triggers a rejoin:** only the main account, or anyone in the group

When a trigger account drops, the rest of the group rejoins too. Accounts outside the group are left alone.

The group is shared by all MuMu instances on the same PC, so you set it up once. On the other instances, start with option 2 and pick "Follow with this group". An instance started with option 1 never rejoins because of the others, but its accounts can still trigger the group.

Every account rejoins with its own link, so give them the same link if they should end up in the same server. In a party, the leader can set [one link for everyone](#one-link-for-the-whole-party).

A drop is anything that makes the rejoiner restart an account that was in game, including scheduled restarts. Pauses, bans, failed joins and rejoins caused by following don't count, and neither does an account that has failed 3 times in a row, so accounts can't keep restarting each other.

In follow mode the rejoiner adds a small script, `zz-rejoiner.luau`, to every executor autoexecute folder it finds each time Roblox starts. It writes down who is in your server, so follow mode also notices an account that is in game but not in your server: if an account your group follows was there and has been missing for 45 seconds, the group rejoins. Without an executor, follow mode still works for drops. Starting with option 1 removes the script the next time Roblox starts.

The dashboard shows whether the main account is being seen, like `Following Name - MuMu 0, seen 12s ago`. If it says `not running` or `never seen`, a drop on that account won't be noticed.

### Parties

A party lets devices on different PCs follow each other. On one PC you don't need it. Open option 3:

- **Make a party** gives you a code like `K7M2-QX4P`. Send it to your friends
- **Join a party** by typing the code, or paste it into Termux
- **Pick a name** when you make or join one, so the others know whose accounts are whose. They see it as `Jake (roblox_username)`. Each device has its own, so type the same one on all of yours. Change it any time with **Change My Name**. Anyone can pick any name, so go by the username if it matters
- **Leave it** or type another code to switch. You can be in one party at a time

If you clone an instance, clone it first and then join on each one. A copy of a device that is already in a party shares its key, so the two keep pushing each other off the live connection

The dashboard lists the other accounts in the party, with the ones that need attention first: offline, not in game, then in game, and how long ago each one last dropped.

Then start follow mode (option 2). Accounts in the party show up in the list, and the group is shared by the whole party. Press **5** on the dashboard to see the code again.

#### Leading a party

The device that made the party leads it. Only the leader can:

- **Lock it** once everyone is in, and nobody else can join, even with the code
- **Kick someone:** pick an account, and its whole device is removed with every account on it. They still have the code, so lock the party too (it asks)
- **Set the party link** for everyone, see below
- **Make someone else leader.** Only the new leader can give it back

If the leader leaves without picking a new one, the party keeps working, but nobody can do these things anymore.

#### One link for the whole party

The leader can set one private server link, and everyone's accounts join it instead of their own. When the leader changes it, everyone in game moves to the new server. Moving doesn't count as a drop. When it's removed, everyone goes back to their own link from their next join.

If a party already has a link when you join, it asks you first. If the leader sets one later, your accounts move to it. To opt out, pick **Use My Own Link** in option 3 at any time.

Everyone in the party can see the link, also after they leave or get kicked.

#### How it works

A party ends by itself after 24 hours with nobody running in it, and its code stops working. Your device stays in the party through restarts until you leave.

Anyone in the party can see its names and usernames and change its group, so only share the code with people you trust. Each device gets its own key when it joins, so nobody can fake a disconnect for an account that is running on another device.

Each device keeps a live connection to the party server, so the others hear about a join or drop within a few seconds. If a device in the group goes silent, the rejoiner checks twice before it follows:

- With the script that follow mode adds, it follows if the account is also gone from your server for 10 seconds. If the account is still there, nothing happens
- Without the script, it waits 45 seconds for the device to come back, then follows once. A device that lost power is noticed after about 90 seconds

If there's no live connection, the dashboard doesn't show `live` and the rejoiner asks the party server every 2 minutes instead, or every minute without the script.

If the server can't be reached, rejoining and following on your own PC keep working. The party code only stays in Termux's own storage, where other apps can't read it. A party holds up to 50 accounts and 50 devices. Each internet connection can make or join about 10 parties a minute, and each device can update about 10 times a minute.

The party server is built in and free to use, so there is nothing to set up. While you're in a party, it gets the name you picked, the usernames on your device, whether they're in game and when they last dropped. Never your password, cookie or your own server link. If the leader sets a party link, that one link is stored on the server until it's removed or the party ends. If you're not in a party, nothing is sent.

### How devices on one PC talk

Devices tell each other through `Download/rejoiner`, which MuMu shares between all instances on the same PC. It holds the group and each account's username, instance number, mode, last drop, whether it's in game and when it was last seen. While the [PC dashboard](#dashboard-on-your-pc) is open it also holds what that page shows, and during **Copy setup** the encrypted copy.

## License

Free for your own personal use. You may not copy, repost, sell, change or decode it. See [LICENSE](LICENSE).
