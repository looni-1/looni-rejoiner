#!/data/data/com.termux/files/usr/bin/python
import glob
import io
import os
import shutil
import subprocess
import urllib.error
import urllib.request
import zipfile

PREFIX = os.environ.get("PREFIX", "/data/data/com.termux/files/usr")
HOME = os.environ.get("HOME", "/data/data/com.termux/files/home")
ANDROID = os.path.isdir("/data/data/com.termux")

REJOIN_BIN = PREFIX + "/bin/rejoin"
LOONI_BIN = PREFIX + "/bin/looni"
BASE = "https://github.com/looni-1/looni-rejoiner/releases/latest/download/"
HERE = os.path.dirname(os.path.abspath(__file__))

LOONI = HOME + "/looni"
SOLVER = LOONI + "/solver"
DEFLARE = HOME + "/deflare"

PROFILE = PREFIX + "/etc/profile.d/rejoin.sh"
BOOT = "/data/adb/service.d/rejoin.sh"
OLD_PROFILE = HOME + "/.config/chromium-stealth"
OLD_SOLVER = (*(f"{DEFLARE}/{name}" for name in ("auto_key.py", "raw.py", "__pycache__")), HOME + "/chrome110_tabs.py",
              HOME + "/chromium_launch.log", HOME + "/stuck_tasks.log")
OLD_CONFIG = (HOME + "/.rejoin.json", HOME + "/.rejoin_status.json", HOME + "/.rejoin_msg",
              HOME + "/.rejoin_pause", HOME + "/rejoin.log")
SHARED = "/sdcard/Download/looniRejoiner"
MIRRORS = PREFIX + "/etc/termux"
UPGRADE = (f"[ -e {MIRRORS}/chosen_mirrors ] || ln -sfn {MIRRORS}/mirrors/default {MIRRORS}/chosen_mirrors; "
           "pkg --check-mirror upgrade -y -o Dpkg::Options::=--force-confold && pkg install -y python")
PROBLEMS = "https://github.com/looni-1/looni-rejoiner/blob/main/GUIDE.md#problems"
LAUNCHER = """#!/data/data/com.termux/files/usr/bin/python
import sys

sys.path.insert(0, "%s")
try:
    from %s import main
except ImportError as e:
    sys.exit(f"Type looni and pick Update, this version doesn't work with your Python ({e})")

if __name__ == "__main__":
    main()
"""
REJOIN_LAUNCHER = LAUNCHER % (LOONI, "looniRejoiner")
SOLVER_LAUNCHER = LAUNCHER % (SOLVER, "looniSolver")

Y, C, M, G, R, X = "\033[93m", "\033[96m", "\033[95m", "\033[92m", "\033[91m", "\033[0m"
BANNER = r"""
██╗      ██████╗  ██████╗ ███╗   ██╗██╗
██║     ██╔═══██╗██╔═══██╗████╗  ██║██║
██║     ██║   ██║██║   ██║██╔██╗ ██║██║
██║     ██║   ██║██║   ██║██║╚██╗██║██║
███████╗╚██████╔╝╚██████╔╝██║ ╚████║██║
╚══════╝ ╚═════╝  ╚═════╝ ╚═╝  ╚═══╝╚═╝"""
OPTIONS = [
    "Install Rejoiner + Auto Delta Key",
    "Install Rejoiner",
    "Update",
    "Uninstall",
    "Exit",
]


def clear():
    os.system("clear" if os.name != "nt" else "cls")


def ask(prompt):
    return input(f"{M}[ Install ] - {prompt}: {X}").strip()


def yes(prompt, default=False):
    return (ask(f"{prompt} ({'Y/n' if default else 'y/N'})").lower() or "ny"[default]) in ("y", "yes")


def run(cmd):
    done = subprocess.run(["sh", "-c", cmd], stdin=subprocess.DEVNULL, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, errors="replace")
    if done.returncode and done.stdout.strip():
        print("\n".join(done.stdout.strip().splitlines()[-8:]))
    return done.returncode


def root(cmd):
    for form in (["su", "-c"], ["su", "0", "sh", "-c"]):
        if shutil.which(form[0]) and subprocess.run([*form, "id -u"], capture_output=True, text=True).stdout.strip() == "0":
            return subprocess.run([*form, cmd]).returncode
    return run(cmd)


def fetch(name):
    if os.path.isfile(f"{HERE}/{name}"):
        with open(f"{HERE}/{name}", "rb") as f:
            return f.read()
    req = urllib.request.Request(BASE + name, headers={"User-Agent": "looni-installer"})
    with urllib.request.urlopen(req, timeout=60) as r:
        return r.read()


def unpack(pack, names):
    if all(os.path.isfile(f"{HERE}/{name}") for name in names):
        return {name: fetch(name) for name in names}
    with zipfile.ZipFile(io.BytesIO(fetch(pack + ".zip"))) as z:
        return {name: z.read(f"{pack}/{name}") for name in names}


def write_exec(path, data):
    os.makedirs(os.path.dirname(path), exist_ok=True)
    tmp = path + ".new"
    with open(tmp, "wb") as f:
        f.write(data)
    os.chmod(tmp, 0o755)
    os.replace(tmp, path)


def need_termux():
    if ANDROID:
        return True
    print(f"{R}This only installs inside Termux on Android. Nothing was changed.{X}")
    return False


def python(code, *args):
    return subprocess.run([PREFIX + "/bin/python", "-c", code, *args], capture_output=True, text=True, timeout=120)


def put_compiled(folder, names, launcher, text):
    tag = python("import sysconfig; print(sysconfig.get_config_var('EXT_SUFFIX'))").stdout.strip()
    new = f"{LOONI}/new"
    shutil.rmtree(new, ignore_errors=True)
    try:
        if not tag.endswith(".so"):
            raise ValueError("Python isn't working here")
        files = unpack(f"looni-{tag.split('-')[2]}", [name + tag for name in names])
        for name in names:
            write_exec(f"{new}/{name}{tag}", files[name + tag])
            done = python("import sys; sys.path.insert(0, sys.argv[1]); __import__(sys.argv[2])", new, name)
            if done.returncode:
                raise ValueError(f"{name} doesn't work on this device: {(done.stderr.strip().splitlines() or ['it crashed'])[-1]}")
        os.makedirs(folder, exist_ok=True)
        for name in names:
            os.replace(f"{new}/{name}{tag}", f"{folder}/{name}{tag}")
            for old in glob.glob(f"{folder}/{name}.*"):
                if os.path.basename(old) != name + tag:
                    os.remove(old)
        write_exec(launcher, text.encode())
    except (urllib.error.HTTPError, KeyError) as e:
        print(f"{R}{f'There is no version for this device yet ({tag[1:-3]}).' if getattr(e, 'code', 404) == 404 else f'Download failed: {e}'}{X}")
        return False
    except Exception as e:
        print(f"{R}Install failed: {e}{X}")
        return False
    finally:
        shutil.rmtree(new, ignore_errors=True)
    return True


def put_self():
    try:
        new = fetch("install.py")
        compile(new, "install.py", "exec")
        write_exec(LOONI_BIN, new)
    except Exception as e:
        print(f"{Y}Couldn't get the newest installer: {e}{X}")


def install_rejoiner():
    if not need_termux():
        return False
    had = os.path.exists(REJOIN_BIN)
    print(f"{C}Updating Termux. This can take a few minutes...{X}")
    if run(UPGRADE):
        print(f"{R}Termux couldn't update, so nothing was installed. Fix: {PROBLEMS}{X}")
        return False
    put_self()
    print(f"{C}Getting the rejoiner...{X}")
    if not put_compiled(LOONI, ["looniRejoiner"], REJOIN_BIN, REJOIN_LAUNCHER):
        return False
    print(f"{G}Rejoiner installed. Type {M}rejoin{G} to open it.{' If it was running, stop it and start it again.' if had else ''}{X}")
    return True


def install_solver():
    if not need_termux():
        return False
    print(f"{C}Getting Chromium for Auto Delta Key. This can take a few minutes...{X}")
    if run("pkg install -y x11-repo") or run("pkg install -y chromium xorg-server-xvfb"):
        print(f"{Y}Couldn't install Chromium or Xvfb. The rejoiner still works, but auto key won't until those are installed.{X}")
    print(f"{C}Getting Auto Delta Key...{X}")
    if not put_compiled(SOLVER, ["raw", "looniSolver"], SOLVER + "/auto_key.py", SOLVER_LAUNCHER):
        return False
    if os.path.isdir(DEFLARE) or os.path.isdir(OLD_PROFILE):
        root("pkill -f '/auto_ke[y].py'")
        root("pkill -f 'chromium-stealt[h]'")
        root(f"[ ! -d {OLD_PROFILE} ] || [ -e {SOLVER}/chromium-profile ] || mv {OLD_PROFILE} {SOLVER}/chromium-profile")
        root(f"rm -rf {' '.join(OLD_SOLVER)}; rmdir {DEFLARE} 2>/dev/null")
    print(f"{G}Auto Delta Key installed.{X}")
    return True


def do_install_both():
    if install_rejoiner():
        install_solver()


def do_update():
    if not need_termux():
        return
    did = False
    if os.path.exists(REJOIN_BIN):
        install_rejoiner()
        did = True
    if os.path.isdir(SOLVER) or os.path.isdir(DEFLARE):
        install_solver()
        did = True
    if not did:
        print(f"{Y}Nothing installed yet. Pick 1 or 2 first.{X}")


def do_uninstall():
    if not need_termux():
        return
    if not yes("Remove the rejoiner, the key solver and their settings? This can't be undone", False):
        return
    for job in ("bin/rejoi[n] run", "/auto_ke[y].py", "chromium-(stealt[h]|profil[e])"):
        root(f"pkill -f '{job}'")
    root(f"rm -rf {' '.join((REJOIN_BIN, LOONI_BIN, PROFILE, BOOT, LOONI, OLD_PROFILE, *OLD_SOLVER, *OLD_CONFIG))}; rmdir {DEFLARE} 2>/dev/null")
    if yes("Also delete the shared folder the PC dashboard uses?", False):
        root(f"rm -rf {SHARED}")
    print(f"{G}Uninstalled.{X}")


def menu():
    actions = [do_install_both, install_rejoiner, do_update, do_uninstall]
    while True:
        clear()
        print(f"{Y}{BANNER}{X}\n")
        for i, name in enumerate(OPTIONS, 1):
            print(f"{C}{i}. {name}{X}")
        choice = ask("\nEnter choice")
        if choice == str(len(OPTIONS)) or not choice:
            return
        if choice.isdigit() and 1 <= int(choice) <= len(actions):
            actions[int(choice) - 1]()
        else:
            print(f"{R}Not a valid option. Enter a number from 1 to {len(OPTIONS)}.{X}")
        input(f"{G}\nPress Enter to continue...{X}")


if __name__ == "__main__":
    try:
        menu()
    except (KeyboardInterrupt, EOFError):
        print()
