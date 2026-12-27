# Phone Remote

Control your **Linux laptop** from your **Android phone**, and control your **Android phone** from your **Linux Desktop App** — directly over **Wi-Fi, Mobile Hotspot, or Tailscale** with **zero cloud dependency**.

> **Privacy-First & Local:** All traffic stays on your local network or Tailscale mesh. No accounts, no cloud relays, no tracking.

---

## Install on Linux (1 Command)

Supports **Ubuntu / Debian / Linux Mint / Pop!_OS / Arch / Manjaro / EndeavourOS / Fedora / openSUSE** (`x86_64` / `amd64`, **Python 3.10–3.14** — no GitHub login required).

```bash
curl -fsSL https://raw.githubusercontent.com/MayureshDarekar47/Linux-Phone-Remote/main/install.sh | bash
```

What the installer sets up automatically:
- Auto-detects your distro (`apt`, `pacman`, `dnf`, or `zypper`) and installs the matching package & dependencies
- Opens firewall ports (`8765/tcp` & `8766/udp`) automatically if `ufw` or `firewalld` is active
- Configures Wayland `ydotool` input permission when needed *(log out & back in once after install)*
- Enables the background autostart service (`phone-remote.service`)
- Launches the **Phone Remote** GTK4 Desktop App

---

## Android App (APK)

Download the companion Android APK from the official Google Drive folder:

- **[Download Android APK (Google Drive)](https://drive.google.com/drive/folders/1aDabI2Fs1nir1usafsEqUC8PEIvkIzck?usp=drive_link)**

*(If access is restricted, request access from the folder page and install the downloaded APK on your Android phone.)*

---

## Features

### Phone → Laptop Control
- **Live System Health:** Battery % & charging indicator, CPU usage, temperature, RAM, disk storage, network name, and uptime
- **Quick Actions:** `Lock`, `Unlock`, `Sleep`, `Reboot`, `Shutdown`, `Mute`, `Mic Mute`, `Fullscreen`, `Kill Win` (force-close stuck windows), `Screenshot` (saves straight to phone Gallery), `Ring / Stop Ring Laptop`, `Terminal`, `Browser`, and `Files`
- **Trackpad & Mouse:** Smooth low-latency touchpad with tap, right-click, scrolling, and **Hold & Double-Tap Drag**
- **Keyboard & Clipboard:** Remote typing, shortcut keys, and seamless two-way clipboard sync
- **Live Laptop Screen Viewer:** Native-resolution streaming (up to 4K / 2160p) with instant first frame and auto-reconnect
- **Media & Display Controls:** Real widescreen `16:9` album & video thumbnails, Play/Pause, Prev/Next, configurable seek step (`±5s / ±10s / ±15s / ±20s`), Volume (`0–100%`), Brightness (`0–100%`, `±5%` step), and smart player switching
- **App & Window Switcher:** Browse open windows, focus, close, and launch desktop apps
- **Fast File Transfer:** Clean `PhoneRemote/` directory (`Inbox/`, `Mobile Shared/`, `Share/`) with auto-save to Phone Gallery, Movies, or Downloads

### Android Widgets & Rich Media Notification
- **Home Screen Widgets:** Multiple layouts including **All-in-One Cyber Deck (4×6)** and **Power Hub Deck (4×6)** featuring live battery/charging & volume rings, Power controls (`Sleep`, `Reboot`, `Shutdown`), `Shot • GAL`, `Kill Win`, toggleable `Ring`, quick app dock, widescreen `16:9` media card, and ultra-fast WebSocket button actions
- **Custom Media Notification:** Rainbow-bordered card with crisp `16:9` video thumbnail, live progress bar, Play/Pause, Prev/Next, and synced seek buttons

### Laptop Desktop App (GTK4 / Libadwaita)
- **Phone Dashboard:** Live phone connection status, battery, and quick actions
- **Phone Control:** Mobile mouse/trackpad plus remote `Back`, `Home`, `Recents`, `Lock`, and media controls
- **Live Phone Screen Mirror:** View your phone screen directly on your laptop
- **Calls & Notifications:** Full-color phone notification mirroring, standalone incoming-call popup card, and smart two-way Bluetooth call audio routing
- **1-Click File Send:** Send photos, videos, and files directly from your laptop into your phone's Gallery/Downloads
- **Themes:** Dark, Light, and Follow System modes

### Android Companion Highlights
- **Background Auto-Connect:** Automatic mDNS discovery and persistent WebSocket reconnection
- **Battery Alerts:** Animated charging/full battery logos with **English & Hindi** voice alerts (`English` / `Hindi` / `Both`)
- **Two-Way Find Ring:** Ring your laptop from your phone or ring your phone from your laptop

---

## First-Time Pairing

1. Launch **Phone Remote** on your Linux laptop (App Menu → **Phone Remote**, or run `phone-remote-app`).
2. Connect both devices to the **same Wi-Fi**, **Mobile Hotspot**, or **Tailscale**.
3. Open **Phone Remote** on your Android phone → **Devices**.
4. Select your laptop (or scan the **QR code** shown in the Desktop App) and accept the 6-digit pairing prompt on your laptop.

---

## Supported Systems

| Component | Support |
| --- | --- |
| **Linux Distros** | Ubuntu 22.04 / 24.04 / 26.04, Debian 12 / 13, Linux Mint, Pop!_OS, Arch, Manjaro, EndeavourOS, Fedora, openSUSE |
| **Architecture** | `x86_64` (`amd64`) |
| **Python Versions** | 3.10, 3.11, 3.12, 3.13, 3.14 (compiled native binaries included) |
| **Display Sessions** | Wayland (Hyprland, GNOME, KDE) & X11 |
| **Network** | Local Wi-Fi, Mobile Hotspot, Tailscale (offline LAN supported) |

---

## Update

Update your Linux laptop app to the latest release anytime:

```bash
phone-remote-update
```
*(Force reinstall current version: `phone-remote-update --force`)*

Close and reopen the **Phone Remote** Desktop App window after updating.

---

## Useful Commands & Troubleshooting

- **Check background server status:**
  ```bash
  systemctl --user status phone-remote.service
  ```
- **Restart background server:**
  ```bash
  systemctl --user restart phone-remote.service
  ```
- **Wayland mouse/keyboard not moving?** Grant `ydotool` `/dev/uinput` access once, then log out and back in:
  ```bash
  echo 'KERNEL=="uinput", GROUP="input", MODE="0660"' | sudo tee /etc/udev/rules.d/99-uinput.rules && sudo udevadm control --reload-rules && sudo udevadm trigger /dev/uinput && sudo usermod -aG input "$USER" && systemctl --user enable --now ydotool
  ```
- **Phone stuck disconnected after a fresh laptop reinstall?**
  Remove the old laptop entry in **Phone Remote → Devices** (or clear app storage in Android Settings) and pair again using the new QR code / 6-digit prompt.

---

## Uninstall

**Ubuntu / Debian / Mint / Pop!_OS:**
```bash
systemctl --user disable --now phone-remote.service 2>/dev/null || true
pkill -f "phone-remote-app|_pr_desktop" 2>/dev/null || true
sudo apt remove --purge -y phone-remote
rm -rf "$HOME/.config/phone-remote"
```

**Arch / Fedora / openSUSE:**
```bash
systemctl --user disable --now phone-remote.service 2>/dev/null || true
pkill -f "phone-remote-app|_pr_desktop" 2>/dev/null || true
sudo rm -rf /opt/phone-remote /usr/bin/phone-remote-app /usr/bin/phone-remote-server /usr/bin/phone-remote-enable-service /usr/bin/phone-remote-update /usr/lib/systemd/user/phone-remote.service /usr/share/applications/phone-remote.desktop /usr/share/applications/com.mayuresh.PhoneRemote.desktop
rm -rf "$HOME/.config/phone-remote"
```
*(To keep your paired phone configuration, skip the final `rm -rf` line.)*

---

## Remote Access via Tailscale (Control from Anywhere)

Want to use **Phone Remote** over mobile data or a different Wi-Fi network without port forwarding? Use **Tailscale** (free encrypted private mesh network).

### 1. Install Tailscale on your Linux laptop
```bash
curl -fsSL https://tailscale.com/install.sh | sh && sudo tailscale up
```
- If Tailscale is not installed yet, this installs it and prints a **login link** — open it in your browser and sign in.
- If Tailscale is already installed and signed in, it keeps your existing setup safely.

Check your laptop's Tailscale IP (`100.x.x.x`):
```bash
tailscale ip -4
```

### 2. Install Tailscale on your Android phone
1. Install **Tailscale** from the Google Play Store.
2. Sign in with the **same account** you used on your laptop.
3. Toggle Tailscale **ON**.

### 3. Connect in Phone Remote
- If already paired on local Wi-Fi/Hotspot, Phone Remote **automatically detects & saves your laptop's `100.x.x.x` Tailscale IP** and connects seamlessly when you're away.
- For manual pairing over Tailscale, connect to `http://<laptop-tailscale-ip>:8765` (replace with the IP from `tailscale ip -4`).

*(Optional firewall note: if `ufw` is active and Tailscale traffic is blocked, run `sudo ufw allow in on tailscale0 to any port 8765 proto tcp`.)*
