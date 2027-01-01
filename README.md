# Roblox Rejoiner

Puts your Roblox accounts back in your server when they crash, disconnect, get kicked or freeze. Runs in Termux on rooted Android emulators, cloud phones and phones.

With a [party](#parties), friends on other PCs join your server and rejoin together with you.

It never asks for your Roblox password or cookie.

**[Install](#install)** · **[Download](https://github.com/looni-1/looni-rejoiner/releases/latest)** · **[What's new](CHANGELOG.md)** · **[Problems](#problems)**

## Requirements

- A **rooted Android device**: MuMu Player (tested), or another emulator, cloud phone or real phone (new, less tested)
- **Android 7 or newer** with **root** turned on
- **[Termux](https://github.com/termux/termux-app/releases)**: download the file ending in `universal.apk`
- **Roblox**, logged in, and a server link: your private server's, or the game's normal link

## Install

**1. Turn on root**

1. On a phone, root it with Magisk, KernelSU or APatch first. On an emulator or cloud phone, turn on **Root** in its settings, then restart it. In MuMu it's under **Settings > Device**
2. Check your Android version in the Android **Settings** app, under **About phone** or **About tablet**
3. Give root access:

**Android 12 or newer**

On a phone with Magisk or APatch, use the steps for Android 11 instead.

1. Open the **KernelSU** app. If you don't have it, get the APK from the [KernelSU page](https://github.com/tiann/KernelSU/releases)
2. In **Superuser**, turn on **Termux** and **Shell**. If Shell isn't listed, turn on **Show system apps** in the menu

**Android 11 or older**

1. Paste this in Termux:

```sh
su -c id
```

2. When Termux asks for Superuser access, tick **Remember choice forever** and tap **Allow**

**2. Paste this in Termux**

```sh
pkg upgrade -y && pkg install -y python
curl -fL -o ~/install.py https://github.com/looni-1/looni-rejoiner/releases/latest/download/install.py
python ~/install.py
```

If it stops and asks something, like `openssl.cnf (Y/I/N/O/D/Z) [default=N]`, press **Enter** to use the default. It can ask more than once.

Pick **1** to install the rejoiner with Auto Delta Key, or **2** for the rejoiner only. It downloads the right files for your device by itself.

<details>
<summary>Install from a zip instead</summary>

1. Download the zip for your device from the [newest release](https://github.com/looni-1/looni-rejoiner/releases/latest). Not sure which one? Run `uname -m` in Termux

| `uname -m` shows | Usually | Download |
| --- | --- | --- |
| `x86_64` | MuMu and most PC emulators | `looni-x86_64.zip` |
| `aarch64` | Phones and most cloud phones | `looni-aarch64.zip` |

2. Put the zip in your device's `Download` folder and paste this in Termux. Tap **Allow** if Android asks:

```sh
termux-setup-storage
pkg upgrade -y && pkg install -y python unzip
unzip -o ~/storage/downloads/looni-$(uname -m).zip -d ~
python ~/looni-$(uname -m)/install.py
```

</details>

**3. Check that it works**

Run `rejoin` and pick option 7 (**Check Setup**). If something fails, see [Problems](#problems).

## How to use

Run `rejoin`, pick option **1** and paste your server link. That's it: it now rejoins by itself, also after you close Termux.

| Option | What it does |
| --- | --- |
| 1. Start Auto Rejoin | Each account rejoins on its own |
| 2. Party | Friends on other PCs, or your own accounts on other instances, join your server and rejoin with you |
| 3. Dashboard | Live status, pause and stop |
| 4. Set Server Link | One link for all accounts, or one each |
| 5. Discord | Webhook for status and screenshots, daily summary (one post for all your instances), how often it updates, who gets pinged |
| 6. Settings | Freeze check, start after reboot, scheduled restart, copy setup, device name. Opens by itself the first time |
| 7. Check Setup | Shows what works on your device |
| 8. View Log | Shows what happened, and saves a copy in `Download/looniRejoiner` that's safe to send when you need help. It shows your Roblox username |
| 9. Get Delta Key | Opens your server, presses **Get key**, and enters the key once you've copied it |

**To update or uninstall,** type `looni`. The menus in `rejoin` tell you when there's an update. Your settings are kept when you update.

**Keep Roblox visible.** Roblox disconnects when another app covers it for about 25 seconds, so the rejoiner brings it back to the front. To use Termux for longer, pause first. With several Roblox apps, use floating or split windows.

**On a phone:** set the screen lock to Swipe or None and keep it charging. The rejoiner turns the screen back on while it runs, so pause it when you want the screen off. It also stops Android's battery saving from closing Termux.

## What it does

- Rejoins after a crash, kick, disconnect, freeze, stuck loading screen, wrong game or when Delta doesn't load
- Watches every Roblox app on the device, including clones
- Waits for your internet to come back, and slows down when an account keeps failing
- Restarts Roblox before it runs out of memory
- Stops and pings you on Discord if an account gets banned

## Parties

**Leader:** pick option 2, then **Make a Party**, choose the server link for the party, and send the 4-letter code to your friends. It's copied for you, and **Copy Party Code** copies it again. When everyone is in, pick **Start Rejoin**. It starts the whole party at once, in your server, and locks it so nobody else can join. Pick **Unlock Party** to let more people in.

**Friends:** pick option 2, then **Join a Party**, and type the code. That's it: it waits in the background, even with Termux closed. When the leader starts, your accounts join their server. Your own saved server isn't changed, it's used again when you're not in a party.

**Your own accounts:** make a party on one instance, then join it with the code on the others. Set it up the same way as with friends.

Everyone shows up on the party screen as soon as they enter the code, even before they're in game. 👑 is the Party Leader.

The leader can change who rejoins with **Change Follow Mode**:

- **All Together** (default): when anyone disconnects, everyone rejoins
- **Follow the Leader:** when the leader disconnects, everyone rejoins. When someone else disconnects, only they rejoin

The leader can also lock the party, kick people, change the server link and pick a new leader.

- With a public game link, Roblox can put people in different servers. Use a private server link to be in the same one
- Only share the code with people you trust. Members see your name, the first letter of your username and the party link. The leader sees your full username, to know who to kick
- The party server gets your nickname, Roblox usernames, whether you're in game and when you last dropped. It also gets the leader's server link, which everyone in the party can see. The other devices get the full usernames too, to check who is in your server, but the rejoiner only shows them to the leader. Without a party, nothing is sent
- When the leader picks **Disband Party**, the party ends and rejoining stops for everyone in it. To keep it going, use **Make Someone Else Leader** first
- A party also ends after 24 hours with nobody in it. It holds up to 50 accounts
- If you clone an instance, clone it first, then join the party on each one
- A party adds a small script, `zz-rejoiner.luau`, to your executor's autoexecute folder. It checks who is in your server. Without an executor, it still works for disconnects

## Dashboard on your PC

See and control all your MuMu instances in your browser (Windows only):

- Status, uptime, logs, a 24-hour timeline, why each account rejoined and how long it was in game before
- An instance shows up as soon as you type `rejoin` in it, or while the rejoiner runs in the background
- Start, pause, rejoin and stop, for one instance or all of them
- **Start** and **Start all** open MuMu too, if it's closed
- Grid, list, or one instance at a time with the arrow keys, and a dark mode
- See the screen and change settings, including the server link
- Notifications when an account is banned or keeps failing, or an instance stops answering

To get it, open **PowerShell** on your PC and paste:

```powershell
iwr -UseBasicParsing https://github.com/looni-1/looni-rejoiner/releases/latest/download/dashboard.bat -OutFile "$([Environment]::GetFolderPath('Desktop'))\Roblox Rejoiner.bat"
```

Then open **Roblox Rejoiner** on your desktop and keep its window open. It updates itself.

Names are hidden, so you can share your screen. Click one to show it. **Show screen** isn't hidden, so names in the game are visible there.

Most of it works through the folder MuMu shares with your PC, which other apps in your instances can also use. **Start**, **Show screen**, **Settings** and **Enter Delta key** go through MuMu's ADB instead, so your server link, key and pictures never touch that folder.

When Delta asks for its key, the rejoiner presses **Get key**. You finish the page in the instance's browser and copy the key. It doesn't rejoin while that page is open. Once the key is copied, it opens Roblox again and enters it. It uses the same key again until Delta refuses it. To do it right away, pick option 9 (**Get Delta Key**). Use Chrome or another Chromium browser, the key can't be read from Firefox. If it can't read the key, paste it with **Enter Delta key** on the dashboard.

## Problems

- **No root:** run `su -c id` in Termux. It should print `uid=0(root)`. If not, check that Termux has root access. Still nothing on an emulator: use the [root backup](#root-backup)
- **Roblox log fails while you're in a game:** only crashes and freezes get noticed there, not kicks or disconnects
- **Screenshots fail, or your script shows a still screen:** turn off the freeze check in Settings
- **Start after reboot isn't available:** your device's root doesn't support it
- **Update failed:** run the install commands again. Your settings are kept
- **PC dashboard says No answer:** type `looni` in that instance and pick **Update**, then stop and start it
- **Start, Show screen or Settings don't work on the PC dashboard:** in MuMu, turn on **Device Settings > Developer options > ADB debug: Enable local connection**
- **Stop Termux from opening the dashboard:** delete `$PREFIX/etc/profile.d/rejoin.sh`. Starting the rejoiner adds it again

### Root backup

Only for emulators where Termux can't get root the normal way. It gets root through ADB instead.

1. Turn on ADB. In MuMu: **Device Settings > Developer options > ADB debug: Enable local connection**
2. Paste this in Termux and tap **Allow** if Android asks:

```sh
pkg install -y android-tools
curl -fL -o $PREFIX/bin/rootsh https://github.com/looni-1/looni-rejoiner/releases/latest/download/rootsh
chmod +x $PREFIX/bin/rootsh
rootsh id
```

It should print `uid=0(root)`. Then run `rejoin` again. It uses the backup by itself.

## License

Free for your own personal use. You may not copy, repost, sell, change or decode it. See [LICENSE](LICENSE).
