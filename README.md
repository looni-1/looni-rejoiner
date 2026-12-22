# Roblox Rejoiner

Auto-rejoiner for rooted Android emulators and cloud phones. Runs inside Termux.

## Install

In Termux:

```sh
pkg upgrade -y && pkg install -y python android-tools
curl -fL -o $PREFIX/bin/rejoin https://raw.githubusercontent.com/looni-1/mumu-rejoiner-dist/main/rejoin.py
curl -fL -o $PREFIX/bin/rootsh https://raw.githubusercontent.com/looni-1/mumu-rejoiner-dist/main/rootsh
chmod +x $PREFIX/bin/rejoin $PREFIX/bin/rootsh
```

Run `rejoin` and open option 8 (**Check Setup**) to see what works on the device. Option 10 updates to the newest version.
