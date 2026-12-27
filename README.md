# Phone Remote — Linux Installer

Control your **Linux laptop** from your **Android phone**, and control your **Android phone** from your **Linux Desktop App** over Wi-Fi, Hotspot, or Tailscale — zero cloud dependency.

## Install on Linux (1 Command)

Supports Ubuntu / Debian / Linux Mint / Pop!_OS (`x86_64` / `amd64`).

```bash
curl -fsSL https://raw.githubusercontent.com/MayureshDarekar47/Linux-Phone-Remote/main/install.sh | bash
```

What it does automatically:
- Downloads and installs the latest `.deb` package and dependencies
- Opens firewall ports (`8765/tcp` & `8766/udp`) if UFW is active
- Sets up Wayland `ydotool` permission if needed *(log out & back in once after install)*
- Enables the background autostart service and launches **Phone Remote**

## Update

```bash
phone-remote-update
```

## Uninstall

```bash
systemctl --user disable --now phone-remote.service 2>/dev/null || true
pkill -f "phone-remote-app|_pr_desktop" 2>/dev/null || true
sudo apt remove --purge -y phone-remote
rm -rf "$HOME/.config/phone-remote"
```
*(To keep your paired phone settings, skip the last `rm -rf` line.)*
