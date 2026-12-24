# Looni Rejoiner

Puts your Roblox accounts back in your private server when they crash, disconnect, get kicked or freeze. Runs in Termux on rooted Android emulators and cloud phones.

With a [party](#parties), your friends' accounts on other PCs rejoin together with yours.

It never asks for your Roblox password or cookie.

## Requirements

- **MuMu Player** (tested), or another rooted emulator or cloud phone (new, less tested)
- **Android 7 or newer** with **root** turned on
- **[Termux](https://github.com/termux/termux-app/releases)**: download the file ending in `universal.apk`
- **Roblox**, logged in, and your private server link

## Install

**1. Turn on root**

1. Turn on **Root** in your emulator's or cloud phone's settings, then restart it. In MuMu it's under **Settings > Device**
2. Give **Termux** root access

**2. Paste this in Termux**

```sh
pkg upgrade -y && pkg install -y python
curl -fL -o $PREFIX/bin/rejoin https://raw.githubusercontent.com/looni-1/looni-rejoiner/main/rejoin.py
chmod +x $PREFIX/bin/rejoin
```

**3. Check that it works**

Run `rejoin` and pick option 8 (**Check Setup**). If something fails, see [Problems](#problems).

## How to use

Run `rejoin`, pick option **1** and paste your private server link. That's it: it now rejoins by itself, also after you close Termux.

| Option | What it does |
| --- | --- |
| 1. Start Auto Rejoin | Each account rejoins on its own |
| 2. Start Follow Mode | When one account drops, the group rejoins together |
| 3. Party | Links you with friends on other PCs |
| 4. Dashboard | Live status, pause and stop |
| 5. Set Private Server Link | One link for all accounts, or one each |
| 6. Set Discord Webhook | Status, screenshots and pings on Discord |
| 7. Settings | Freeze check, start after reboot, scheduled restart, daily summary, copy setup |
| 8. Check Setup | Shows what works on your device |
| 9. View Log | Shows what happened |
| 10. Update | Gets the newest version and keeps your settings |

**Keep Roblox visible.** Roblox disconnects when another app covers it for about 25 seconds, so the rejoiner brings it back to the front. To use Termux for longer, pause first. With several Roblox apps, use floating or split windows.

## What it does

- Rejoins after a crash, kick, disconnect, freeze, stuck loading screen or wrong game
- Watches every Roblox app on the device, including clones
- Waits for your internet to come back, and slows down when an account keeps failing
- Restarts Roblox before it runs out of memory
- Stops and pings you on Discord if an account gets banned

## Follow mode

Pick the accounts in the group, then choose who triggers a rejoin: only the main account, or anyone. All MuMu instances on the same PC share the group. Start each one with option 2.

Accounts use their own link, so give them the same one to end up in the same server.

Follow mode adds a small script, `zz-rejoiner.luau`, to your executor's autoexecute folder. It checks who is in your server. Without an executor, follow mode still works for disconnects.

## Parties

1. One person opens option 3, picks **Make a Party** and sends the code
2. Friends open option 3, pick **Join a Party** and type the code
3. Everyone starts follow mode (option 2)

The leader can lock the party, kick people, pick a new leader and set one server link for everyone. To keep your own link, pick **Use My Own Link**.

- Only share the code with people you trust. Members can see the names, usernames and party link, and change the group
- The party server gets your nickname, Roblox usernames, whether you're in game and when you last dropped. If the leader sets a party link, it gets that too. It never gets your own link. Without a party, nothing is sent
- A party ends after 24 hours with nobody running in it. It holds up to 50 accounts
- If you clone an instance, clone it first, then join the party on each one

## Dashboard on your PC

See and control all your MuMu instances in your browser (Windows only):

- Status, uptime, a 24-hour timeline and why each account rejoined
- Start, pause, rejoin, update and stop
- See the screen and change settings, including the server link
- Notifications when an account is banned or keeps failing, or an instance stops answering

To get it, open **PowerShell** on your PC and paste:

```powershell
iwr -UseBasicParsing https://raw.githubusercontent.com/looni-1/looni-rejoiner/main/dashboard.bat -OutFile "$([Environment]::GetFolderPath('Desktop'))\Looni Dashboard.bat"
```

Then open **Looni Dashboard** on your desktop and keep its window open. To update it, close it and run the command again.

Names are hidden, so you can share your screen. Click one to show it. **Show screen** isn't hidden, so names in the game are visible there.

Most of it works through the folder MuMu shares with your PC, which other apps in your instances can also use. **Start**, **Show screen** and **Settings** go through MuMu's ADB instead, so your server link and pictures never touch that folder.

## Problems

- **No root:** run `su -c id` in Termux. It should print `uid=0(root)`. If not, check that Termux has root access. Still nothing on an emulator: use the [root backup](#root-backup)
- **Roblox log fails while you're in a game:** rejoining can't work on that device
- **Screenshots fail, or your script shows a still screen:** turn off the freeze check in Settings
- **Start after reboot isn't available:** your device's root doesn't support it
- **Update failed:** run the install commands again. Your settings are kept
- **PC dashboard says No answer:** update that instance with option 10, then stop and start it
- **Start, Show screen or Settings don't work on the PC dashboard:** in MuMu, turn on **Device Settings > Developer options > ADB debug: Enable local connection**
- **Stop Termux from opening the dashboard:** delete `$PREFIX/etc/profile.d/rejoin.sh`. Starting the rejoiner adds it again

### Root backup

Only for emulators where Termux can't get root the normal way. It gets root through ADB instead.

1. Turn on ADB. In MuMu: **Device Settings > Developer options > ADB debug: Enable local connection**
2. Paste this in Termux and tap **Allow** if Android asks:

```sh
pkg install -y android-tools
curl -fL -o $PREFIX/bin/rootsh https://raw.githubusercontent.com/looni-1/looni-rejoiner/main/rootsh
chmod +x $PREFIX/bin/rootsh
rootsh id
```

It should print `uid=0(root)`. Then run `rejoin` again. It uses the backup by itself.

## License

Free for your own personal use. You may not copy, repost, sell, change or decode it. See [LICENSE](LICENSE).
