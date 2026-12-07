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
wget -O /tmp/phone-remote-linux.tar.gz https://github.com/MayureshDarekar47/Linux-Phone-Remote/releases/latest/download/phone-remote-linux.tar.gz
```

**Step 2: Extract**

```bash
tar -xzf /tmp/phone-remote-linux.tar.gz -C /tmp
```

**Step 3: Run the installer**

```bash
cd /tmp/phone-remote-linux
chmod +x install.sh
./install.sh -y
```

**Step 4: Launch**

```bash
phone-remote-app
```

---

## 2. Required Linux Setup

### Firewall Configuration

Allow the required ports:

```bash
sudo ufw allow 8765/tcp
sudo ufw allow 8766/udp
sudo ufw reload
```

For Fedora or other systems using firewalld:

```bash
sudo firewall-cmd --permanent --add-port=8765/tcp --add-port=8766/udp
sudo firewall-cmd --reload
```

### Verify Background Services

```bash
phone-remote-enable-service
systemctl --user is-active phone-remote.service ydotool.service
```

### Network Connection

Connect your phone and laptop using one of these methods:

- **Same Wi-Fi:** Both devices should be connected to the same Wi-Fi network.
- **Mobile Hotspot:** Connect your laptop to your phone's hotspot.
- **Tailscale:** Useful when devices are on different networks or the router blocks local device communication.

For Tailscale:

```bash
sudo tailscale up
tailscale ip -4
```

Install Tailscale on Android too, then use the laptop's Tailscale IP in Phone Remote.

### Check the Local Server

```bash
curl http://127.0.0.1:8765/info
```

Check listening ports:

```bash
ss -tulnp | grep -E "8765|8766"
```

---

## 3. Launch Commands

Launch the native desktop app:

```bash
phone-remote-app
```

Run the server manually in the foreground:

```bash
phone-remote-server
```

---

## 4. Update Linux App

Both the `.deb` and portable installations include the update command.

```bash
phone-remote-update
```

Force reinstall the same version:

```bash
phone-remote-update --force
```

After updating, close and reopen the Phone Remote desktop app if it was already running.

---

## 5. Uninstall Linux App

### If Installed Using the .deb Package

Stop and disable the service:

```bash
systemctl --user disable --now phone-remote.service 2>/dev/null || true
pkill -f "[/]desktop_app.py" || true
```

Remove the application:

```bash
sudo apt remove --purge -y phone-remote
```

To also remove saved configuration and pairing data:

```bash
rm -rf "$HOME/.config/phone-remote"
```

### If Installed Using the Portable Bundle

```bash
pkill -f "[/]desktop_app.py" || true
cd /tmp/phone-remote-linux
./install.sh --uninstall
```

To also remove saved configuration, use:

```bash
./install.sh --purge
```

---

## 6. Wayland Mouse and Keyboard Setup

On Wayland sessions such as GNOME, KDE Wayland and Hyprland, `ydotool` may require access to `/dev/uinput`.

Run:

```bash
echo 'KERNEL=="uinput", GROUP="input", MODE="0660"' | sudo tee /etc/udev/rules.d/99-uinput.rules
```

Reload udev rules:

```bash
sudo udevadm control --reload-rules
sudo udevadm trigger /dev/uinput
```

Add your user to the input group:

```bash
sudo usermod -aG input "$USER"
```

Log out and log back in. Then run:

```bash
systemctl --user enable --now ydotool
```

---

## 7. Install Phone Remote on Android

### First-Time Installation

1. Download the Android APK using the link below.
2. Open the downloaded APK on your Android phone.
3. Allow **Install unknown apps** if Android asks for permission.
4. Complete the installation.
5. Connect your phone and laptop to the same Wi-Fi, mobile hotspot or Tailscale network.
6. Open Phone Remote on Android.
7. Go to the **Devices** tab and select your laptop.
8. Alternatively, use **+ Add Laptop by IP** or **Settings → Connect by IP**.
9. Accept the six-digit pairing request on your laptop.

### Recommended Android Permissions

For reliable background auto-connect and complete functionality:

- Allow Unrestricted Battery Usage.
- Enable Notification Access for laptop notification synchronization.
- Enable Accessibility → Phone Remote Touch Control for laptop-to-phone mouse and tap control.

Keep the app connected and use its **Disconnect** option when you want to stop the connection.

### Download Android APK

[Download PhoneRemote-latest.apk](https://drive.google.com/file/d/1pvwZ0HT7YUZt-jWWdyGLAweJhdooC0QZ/view?usp=drive_link)

### Update Android App

1. Download the latest APK from the link above.
2. Open the APK on your Android phone.
3. Install it over the existing app.
4. Your existing pairing and settings should remain intact when the update is compatible and signed with the same signing key.

---

## 8. Releases and Downloads

All prebuilt Linux installers are available in the public GitHub Releases section.

**Linux installers:**

- [Download Linux .deb Package](https://github.com/MayureshDarekar47/Linux-Phone-Remote/releases/latest/download/phone-remote-linux.deb)
- [Download Portable Linux Bundle](https://github.com/MayureshDarekar47/Linux-Phone-Remote/releases/latest/download/phone-remote-linux.tar.gz)

**Android installer:**

- [Download Android APK](https://drive.google.com/file/d/1pvwZ0HT7YUZt-jWWdyGLAweJhdooC0QZ/view?usp=drive_link)

[View All GitHub Releases](https://github.com/MayureshDarekar47/Linux-Phone-Remote/releases)

---

## Important Notes

- This repository distributes prebuilt installers and installation instructions only.
- Application source code is not included in this repository.
- No source-code cloning is required to install or use the application.
- Phone Remote is designed for local network communication and does not require a cloud server.
- Network permissions, firewall settings and Android permissions may be required for all features to work correctly.

---

**Phone Remote — Connect your Android phone and Linux laptop.**
