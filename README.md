# Roblox Rejoiner

Keeps your Roblox accounts online and in game. When one crashes, disconnects, gets kicked, or freezes, it rejoins a saved server automatically.

Runs in Termux on rooted Android emulators, cloud phones and phones. It never asks for your Roblox password or cookie.

**[Install](#install)** · **[How to use](#how-to-use)** · **[Parties](#parties)** · **[PC dashboard](#pc-dashboard)** · **[Guide](GUIDE.md)** · **[Problems](GUIDE.md#problems)** · **[What's new](CHANGELOG.md)**

- **Rejoins** after a crash, kick, disconnect, freeze, stuck loading screen or wrong game
- **Runs every account** on the device. Including cloned Roblox apps and MuMuPlayer instances
- **Parties:** everyone rejoins together, whether it be with friends on other devices
- **PC dashboard:** control all your MuMu instances from your browser
- **Discord:** status, screenshots and pings
- **Delta:** detects when you don't have a Delta key, solves it with Auto Delta Key, and enters it for you

## Requirements

- An Android device with **root**, on **Android 7 or newer**.
- **[Termux](https://github.com/termux/termux-app/releases)**: download the file ending in `universal.apk`
- **Roblox**, logged in
- A **server link**: your private server's, or a game's normal link

## Install

### 1. Turn on root

- **MuMu:** turn on **Root** in **Settings > Device**, then restart it
- **Other emulators and cloud phones:** turn on root in the settings, then restart
- **Phones:** root it first with Magisk, KernelSU or APatch

### 2. Allow Termux to use root

Your Android version is in the Android **Settings** app, under **About phone** or **About tablet**.

**Android 12 or newer, or any phone with KernelSU**

1. Open the **KernelSU** app. If an emulator or cloud phone doesn't have it, [download the APK](https://github.com/tiann/KernelSU/releases)
2. In **Superuser**, turn on **Termux** and **Shell**. If Shell isn't listed, turn on **Show system apps** in the menu

**Android 11 or older, or any phone with Magisk or APatch**

1. Paste this in Termux:

   ```sh
   su -c id
   ```

2. If you're asked for Superuser access, tick **Remember choice forever** and tap **Allow**

### 3. Install the rejoiner

Paste this in Termux:

```sh
pkg upgrade -y && pkg install -y python
curl -fL -o $PREFIX/bin/looni https://github.com/looni-1/looni-rejoiner/releases/latest/download/install.py
chmod +x $PREFIX/bin/looni
looni
```

If it stops with a question like `openssl.cnf (Y/I/N/O/D/Z) [default=N]`, press **Enter**. This can happen more than once.

Then pick one:

- **1. Install Rejoiner + Auto Delta Key:** also gets Delta's key for you
- **2. Install Rejoiner:** raw rejoiner, no delta key solver.

It downloads the right files for your device by itself.

You only need these commands once. After this, just type `looni` to open the installer again.

### 4. Start it

1. Type `rejoin`. Settings opens the first time: turn on what you want, then press **Enter**
2. Pick **7** (Check Setup). When it asks to add a server link, press **Enter** and paste yours
3. If **Roblox log** says **FAIL**, join any game once and check again. For anything else, see [Problems](GUIDE.md#problems)
4. Pick **1** (Start Auto Rejoin)

It keeps running after you close Termux.

## How to use

Type `rejoin` to open the menu. While it's running, you see the live status first. Press **3** there to get to the menu.

| Option | What it does |
| --- | --- |
| **1. Start Auto Rejoin** | Keeps each account in your server |
| **2. Party** | Rejoins together with friends or your other instances |
| **3. Dashboard** | Shows live status. Pause or stop it here |
| **4. Set Server Link** | One link for all accounts, or one each |
| **5. Discord** | Status, screenshots, daily summary and who gets pinged |
| **6. Settings** | Freeze check, start after reboot, scheduled restart, copy setup to other instances, device name |
| **7. Check Setup** | Shows what works on your device |
| **8. View Log** | Shows what happened and saves a copy you can send when you need help |
| **9. Get Delta Key** | Gets and enters a Delta key now |

**Keep Roblox on screen.** Roblox disconnects when another app covers it for about 25 seconds, so the rejoiner brings it back to the front. Pause it first if you need another app for longer. With several Roblox apps, use floating or split windows.

**On a phone,** set the screen lock to **Swipe** or **None** and keep it charging. The screen stays on while the rejoiner runs, so pause it when you want the screen off.

### Update or uninstall

Type `looni`, then pick **3** (Update) or **4** (Uninstall). The menus in `rejoin` tell you when there's an update, and updating keeps your settings. Stop the rejoiner and start it again afterwards.

## Parties

Everyone joins the same server and rejoins together.

- **Leader:** pick **2** (Party), then **Make a Party**. Send the 4-letter code to your friends, and pick **Start Rejoin** when everyone is in
- **Everyone else:** pick **2** (Party), then **Join a Party**, and type the code

More in the [guide](GUIDE.md#parties), including who rejoins when someone disconnects.

## PC dashboard

See and control all your MuMu instances in your browser. Windows only.

Open **PowerShell** on your PC and paste:

```powershell
iwr -UseBasicParsing https://github.com/looni-1/looni-rejoiner/releases/latest/download/dashboard.bat -OutFile "$([Environment]::GetFolderPath('Desktop'))\Roblox Rejoiner.bat"
```

Then open **Roblox Rejoiner** on your desktop and keep its window open. It updates itself. An instance shows up once you type `rejoin` in it.

See [what it can do](GUIDE.md#pc-dashboard).

## Help

See [Problems](GUIDE.md#problems) for common fixes, or [report a bug](https://github.com/looni-1/looni-rejoiner/issues/new/choose). [Privacy](GUIDE.md#privacy) lists what gets sent and who sees it.

## License

Free for your own personal use. You may not copy, repost, sell, change or decode it. See [LICENSE](LICENSE).
