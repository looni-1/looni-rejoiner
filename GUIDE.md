# Guide

Everything beyond the [README](README.md).

**[Parties](#parties)** · **[PC dashboard](#pc-dashboard)** · **[Delta key](#delta-key)** · **[Problems](#problems)** · **[Root backup](#root-backup)** · **[Privacy](#privacy)**

## Parties

Everyone in a party joins the same server and rejoins together. It works with friends, or with your own accounts on other instances.

**Leader**

1. Pick **2** (Party), then **Make a Party**, and choose the server link
2. Send the 4-letter code to your friends. It's already copied
3. When everyone is in, pick **Start Rejoin**. This also locks the party. Pick **Unlock Party** to let more people in

**Everyone else**

1. Pick **2** (Party), then **Join a Party**, and type the code
2. Wait. Your accounts join when the leader starts, even with Termux closed

Use a private server link. With a game's normal link, Roblox can put people in different servers.

**Change Follow Mode** sets who rejoins:

- **All Together** (default): when anyone disconnects, everyone rejoins
- **Follow the Leader:** when the leader disconnects, everyone rejoins. When someone else does, only they rejoin

### Good to know

- The leader can also lock the party, kick people, change the server link and pick a new leader
- **Disband Party** ends it and stops rejoining for everyone. To keep it going without you, use **Make Someone Else Leader** first
- A party holds up to 50 accounts, and ends after 24 hours with nobody in it
- Your own saved server link isn't changed. It's used again when you leave the party
- If you clone an instance, clone it first, then join the party on each one
- A party adds a small script, `zz-rejoiner.luau`, to your executor's autoexecute folder to check who is in your server. Without an executor, parties still work for disconnects

## PC dashboard

See and control all your MuMu instances in your browser. Windows only. [How to get it](README.md#pc-dashboard).

- Start, pause, rejoin or stop one instance or all of them. Starting opens MuMu too, if it's closed
- See status, uptime, logs, a 24-hour timeline and why each account rejoined
- See the screen, change settings and enter a Delta key
- Get a notification when an account is banned, keeps failing, or an instance stops answering

Account names are hidden until you click them, so you can share your screen. **Show screen** doesn't hide names in the game.

## Delta key

When Delta asks for a key, the rejoiner presses **Get key**.

- **With Auto Delta Key,** it gets the key by itself. If that doesn't work, finish the page yourself
- **Without it,** finish the page in the device's browser and copy the key

It then goes back to Roblox and enters the key. It uses the same key until Delta refuses it.

Use Chrome or another Chromium browser, because it can't read the key from Firefox. If the key still isn't read, paste it with **Enter Delta key** on the PC dashboard.

## Problems

| Problem | Fix |
| --- | --- |
| **No root** | Run `su -c id` in Termux. It should print `uid=0(root)`. If not, allow Termux again in [step 2](README.md#2-allow-termux-to-use-root). Still nothing on an emulator? Use the [root backup](#root-backup) |
| **Roblox log fails** | Join a game, then check again. If it still fails, only crashes and freezes get noticed on that device, not kicks or disconnects |
| **Screenshots fail, or your script shows a still screen** | Turn off the freeze check in **Settings** |
| **Start after reboot isn't available** | It needs KernelSU, Magisk or APatch |
| **Termux couldn't update**, `unexpected size` or `Mirror sync in progress?` | Termux picked a broken download server. Run the [install commands](README.md#install) again, they switch it to Termux's main server. If that server doesn't work for you, run `termux-change-repo` and pick another |
| **Update failed** | Run the [install commands](README.md#install) again. Your settings are kept |
| **PC dashboard says No answer** | Type `looni` in that instance and pick **Update**, then stop and start the rejoiner |
| **Start, Show screen or Settings don't work on the PC dashboard** | In MuMu, turn on **Device Settings > Developer options > ADB debug: Enable local connection** |
| **Termux opens the dashboard every time** | Delete `$PREFIX/etc/profile.d/rejoin.sh`. Starting the rejoiner adds it again |

Something else? [Report a bug](https://github.com/looni-1/looni-rejoiner/issues/new/choose) and attach the log from **View Log**. It hides links, keys and party codes, but shows your Roblox username.

## Root backup

Only for emulators where Termux can't get root the normal way. It gets root through ADB instead.

1. Turn on ADB. In MuMu: **Device Settings > Developer options > ADB debug: Enable local connection**
2. Paste this in Termux and tap **Allow** if Android asks:

   ```sh
   pkg install -y android-tools
   curl -fL -o $PREFIX/bin/rootsh https://github.com/looni-1/looni-rejoiner/releases/latest/download/rootsh
   chmod +x $PREFIX/bin/rootsh
   rootsh id
   ```

It should print `uid=0(root)`. Then type `rejoin` again. It uses the backup by itself.

## Privacy

- **Without a party,** nothing is sent to the party server
- **In a party,** the party server gets your nickname, Roblox usernames, whether you're in game and when you last dropped, plus the leader's server link
- **Party members** see your nickname, the first letter of your username and the party's server link. The leader sees your full username. The other devices also get full usernames to check who is in your server, but only show them to the leader. Only share the code with people you trust
- **Discord** posts only go to the webhook you set
- **The PC dashboard** mostly works through the folder MuMu shares with your PC, which other apps in your instances can also read. Your server link, key and screen pictures go through ADB instead and never touch that folder
