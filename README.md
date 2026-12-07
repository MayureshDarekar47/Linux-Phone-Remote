# Phone Remote — Linux & Android

Control your **Linux laptop from your Android phone** and control your **Android phone from your Linux desktop app** over local Wi-Fi, mobile hotspot, or Tailscale — with zero cloud dependency.

> **Installation only:** This repository provides prebuilt installers and documentation. It does not contain the application source code.

## Features

### Phone → Linux Laptop

- Live laptop dashboard: battery, CPU, RAM, storage, volume, brightness, network and uptime
- Quick Actions: Mute, Play/Pause and Ring
- Lock Screen with timer
- Presentation mode
- Touchpad and mouse control with Hold Drag, Double-Tap Drag and scrolling
- Keyboard and shortcut controls
- Live laptop screen viewer
- Media controls
- App Search with application icons
- Workspace and Window Switcher
- Clipboard synchronization
- Screenshot capture and direct phone download
- File upload and download
- Open URL and Find/Ring Laptop

### Linux Desktop App — GTK4 + Libadwaita

- Connected phone status and battery telemetry
- Mobile mouse and trackpad control
- Back, Home, Recents, Lock, Media and Ring controls
- Live phone screen mirroring
- Full-color notification mirroring
- Auto-lock on disconnect
- Automatic Bluetooth connection
- Synced settings and Light/Dark/System themes
- Connection diagnostics

### Android Companion — v2.4.23

- 10 animated multi-color battery logo designs
- Automatic first-launch battery optimization prompt
- Persistent background auto-connect after pairing
- Quick Settings tile for laptop Play/Pause
- Home-screen widget with Volume, Play/Pause and Lock controls
- Two-way calls and alarm features

---

## 1. Install on Linux

### Option A — Ubuntu / Debian / Linux Mint (Recommended)

Open Terminal and run:

**Step 1: Download the installer**

```bash
wget -O /tmp/phone-remote-linux.deb https://github.com/MayureshDarekar47/Linux-Phone-Remote/releases/latest/download/phone-remote-linux.deb
```

**Step 2: Install Phone Remote**

```bash
sudo apt install -y /tmp/phone-remote-linux.deb
```

**Step 3: Enable the background service**

```bash
phone-remote-enable-service
```

**Step 4: Launch the desktop app**

```bash
phone-remote-app
```

### Option B — Other Linux Distributions (Portable Bundle)

For distributions such as Arch, Fedora and openSUSE, use the portable bundle if its dependencies are available.

**Step 1: Download**

```bash
wget -O /tmp/phone-remote-linux.tar.gz https://github.com/
