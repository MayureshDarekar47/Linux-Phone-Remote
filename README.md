
## 🐧 Linux Installation

Install Phone Remote directly from your Linux Terminal. No browser download required!

### Option 1: Ubuntu / Debian / Linux Mint

Copy and paste these commands one by one:

**1. Download Phone Remote**
```bash
wget -O /tmp/phone-remote-linux.deb https://github.com/MayureshDarekar47/Linux-Phone-Remote/releases/latest/download/phone-remote-linux.deb
```

**2. Install the application**
```bash
sudo apt install -y /tmp/phone-remote-linux.deb
```

**3. Enable background service**
```bash
phone-remote-enable-service
```

**4. Launch Phone Remote**
```bash
phone-remote-app
```

### Option 2: Other Linux Distributions

**1. Download the portable package**
```bash
wget -O /tmp/phone-remote-linux.tar.gz https://github.com/MayureshDarekar47/Linux-Phone-Remote/releases/latest/download/phone-remote-linux.tar.gz
```

**2. Extract the package**
```bash
tar -xzf /tmp/phone-remote-linux.tar.gz -C /tmp
```

**3. Install Phone Remote**
```bash
cd /tmp/phone-remote-linux
chmod +x install.sh
./install.sh -y
```

**4. Launch Phone Remote**
```bash
phone-remote-app
```

### Firewall Setup

Allow Phone Remote network communication:

```bash
sudo ufw allow 8765/tcp
sudo ufw allow 8766/udp
sudo ufw reload
```

### Update Phone Remote

```bash
phone-remote-update
```

### Uninstall Phone Remote

For Ubuntu / Debian installations:

```bash
sudo apt remove --purge -y phone-remote
```

To remove saved configuration too:

```bash
rm -rf "$HOME/.config/phone-remote"
```

### Downloads

[View All Linux Releases](https://github.com/MayureshDarekar47/Linux-Phone-Remote/releases)
