# Linux-Phone-Remote

# 📱 Phone Remote for Linux

Control your Linux laptop from your Android phone, and control your Android phone from your Linux desktop.

Works over local Wi-Fi, mobile hotspot, or Tailscale — with zero cloud dependency.

## ✨ Features

- Control Linux laptop from Android.
- Control Android phone from Linux desktop app.
- Trackpad, mouse, keyboard and media controls.
- File transfer, clipboard sync and screenshot capture.
- Phone screen mirroring and notification mirroring.
- Automatic background connection.
- Supports Wi-Fi, hotspot and Tailscale.

## 🐧 Linux Installation

### Option 1: Ubuntu / Debian / Linux Mint (.deb)

**Step 1 — Download the installer**

```bash
wget "https://github.com/MayureshDarekar47/Linux-Phone-Remote/releases/latest/download/phone-remote-linux.deb" -O phone-remote-linux.deb
```

**Step 2 — Install Phone Remote**

```bash
sudo apt install -y ./phone-remote-linux.deb
```

**Step 3 — Enable the background service**

```bash
phone-remote-enable-service
```

**Step 4 — Launch the application**

```bash
phone-remote-app
```

### Option 2: Other Linux distributions (Portable Bundle)

**Step 1 — Download the portable bundle**

```bash
wget "https://github.com/MayureshDarekar47/Linux-Phone-Remote/releases/latest/download/phone-remote-linux.tar.gz" -O phone-remote-linux.tar.gz
```

**Step 2 — Extract the bundle**

```bash
tar -xzf phone-remote-linux.tar.gz
cd phone-remote-linux
```

**Step 3 — Install**

```bash
chmod +x install.sh
./install.sh -y
```

**Step 4 — Launch**

```bash
phone-remote-app
```

## 🔧 Required Linux Setup

Allow the required firewall ports:

```bash
sudo ufw allow 8765/tcp
sudo ufw allow 8766/udp
sudo ufw reload
```

Enable the background service:

```bash
phone-remote-enable-service
```

Check service status:

```bash
systemctl --user is-active phone-remote.service ydotool.service
```

## 📶 Network Setup

- Connect your Android phone and Linux laptop to the same Wi-Fi.
- Alternatively, connect your laptop to your phone's hotspot.
- Tailscale can be used to connect across different networks.

For Tailscale:

```bash
sudo tailscale up
tailscale ip -4
```

## 🔄 Update Phone Remote

```bash
phone-remote-update
```

## 🗑️ Uninstall Phone Remote

```bash
sudo apt remove --purge -y phone-remote
```

To remove paired phone configuration too:

```bash
rm -rf "$HOME/.config/phone-remote"
```

## 📱 Android Installation

Download the latest Android APK from the Releases section of this repository.

Install the APK and connect your phone and laptop to the same network.

## 📦 Downloads

Get the latest Linux installers and Android APK from:

[Download Latest Release](https://github.com/MayureshDarekar47/Linux-Phone-Remote/releases/latest)

---

**Phone Remote — Connect your Android phone and Linux laptop.**
