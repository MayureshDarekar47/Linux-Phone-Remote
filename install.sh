#!/usr/bin/env bash
# Phone Remote — Public Universal Linux 1-Command Installer
# Supports Debian/Ubuntu/Mint/Pop!_OS (.deb), Arch/Manjaro/EndeavourOS (pacman),
# Fedora (dnf), and openSUSE (zypper) on x86_64 (Python 3.10–3.14).
set -euo pipefail

REPO_SLUG="MayureshDarekar47/Linux-Phone-Remote"
TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

echo "══════════════════════════════════════════════════════════"
echo "  Phone Remote — Universal Linux Installer"
echo "══════════════════════════════════════════════════════════"

ARCH="$(uname -m)"
if [ "$ARCH" != "x86_64" ] && [ "$ARCH" != "amd64" ]; then
  echo "Error: Unsupported architecture '$ARCH' (x86_64/amd64 required)." >&2
  exit 1
fi

SESSION="${XDG_SESSION_TYPE:-}"
if [ -z "$SESSION" ]; then
  [ -n "${WAYLAND_DISPLAY:-}" ] && SESSION="wayland" || SESSION="x11"
fi

PKG_MGR=""
if command -v apt-get >/dev/null 2>&1 && command -v dpkg >/dev/null 2>&1; then
  PKG_MGR="apt"
elif command -v pacman >/dev/null 2>&1; then
  PKG_MGR="pacman"
elif command -v dnf >/dev/null 2>&1; then
  PKG_MGR="dnf"
elif command -v zypper >/dev/null 2>&1; then
  PKG_MGR="zypper"
else
  echo "Error: Unsupported Linux distro (supported: apt/Debian/Ubuntu, pacman/Arch, dnf/Fedora, zypper/openSUSE)." >&2
  exit 1
fi

echo "  Detected distro  : $PKG_MGR ($ARCH, $SESSION)"

ensure_curl() {
  if command -v curl >/dev/null 2>&1; then
    return 0
  fi
  echo "→ Installing curl …"
  case "$PKG_MGR" in
    apt)    sudo apt-get update -qq && sudo apt-get install -y curl ;;
    pacman) sudo pacman -S --needed --noconfirm curl ;;
    dnf)    sudo dnf install -y curl ;;
    zypper) sudo zypper install -y curl ;;
  esac
}
ensure_curl

PY_VER="$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")' 2>/dev/null || echo unknown)"
PY_TAG="cpython-$(printf '%s' "$PY_VER" | tr -d '.')"
echo "  Detected Python  : $PY_VER"

if [ "$PKG_MGR" = "apt" ]; then
  DEB_PATH="$TMPDIR/phone-remote-linux.deb"
  echo "→ Downloading latest Phone Remote (.deb) …"
  curl -fL --http1.1 --retry 5 --retry-delay 2 --retry-all-errors --progress-bar \
    "https://github.com/$REPO_SLUG/releases/latest/download/phone-remote-linux.deb" \
    -o "$DEB_PATH"

  DEB_LIST="$(dpkg-deb -c "$DEB_PATH")"
  if ! printf '%s\n' "$DEB_LIST" | grep -q "_pr_server\.$PY_TAG"; then
    echo ""
    echo "⚠️  Current release does not include a binary for Python $PY_VER yet." >&2
    echo "    Available builds:" >&2
    printf '%s\n' "$DEB_LIST" | grep -oE "_pr_server\.cpython-[0-9]+" | sort -u >&2 || true
    exit 1
  fi

  echo "→ Installing package and dependencies via apt …"
  sudo apt-get update -qq
  sudo apt-get install -y "$DEB_PATH"
else
  # Install distro runtime dependencies first (uses host GTK4 / Libadwaita / PyGObject / aiohttp)
  case "$PKG_MGR" in
    pacman)
      PKGS=(python python-aiohttp python-gobject python-cairo gtk4 libadwaita playerctl libpulse brightnessctl xdg-utils libnotify avahi curl)
      [ "$SESSION" = "wayland" ] && PKGS+=(ydotool wl-clipboard grim) || PKGS+=(xdotool xclip scrot)
      echo "→ Installing dependencies via pacman …"
      sudo pacman -S --needed --noconfirm "${PKGS[@]}"
      ;;
    dnf)
      PKGS=(python3 python3-aiohttp python3-gobject python3-cairo gtk4 libadwaita playerctl pulseaudio-utils brightnessctl xdg-utils libnotify avahi-tools curl)
      [ "$SESSION" = "wayland" ] && PKGS+=(ydotool wl-clipboard grim) || PKGS+=(xdotool xclip scrot)
      echo "→ Installing dependencies via dnf …"
      sudo dnf install -y "${PKGS[@]}"
      ;;
    zypper)
      PKGS=(python3 python3-aiohttp python3-gobject python3-cairo gtk4 libadwaita playerctl pulseaudio-utils brightnessctl xdg-utils libnotify-tools avahi-utils curl)
      [ "$SESSION" = "wayland" ] && PKGS+=(ydotool wl-clipboard grim) || PKGS+=(xdotool xclip scrot)
      echo "→ Installing dependencies via zypper …"
      sudo zypper install -y "${PKGS[@]}"
      ;;
  esac

  TAR_PATH="$TMPDIR/phone-remote-linux-x86_64.tar.gz"
  echo "→ Downloading latest Phone Remote (portable x86_64) …"
  curl -fL --http1.1 --retry 5 --retry-delay 2 --retry-all-errors --progress-bar \
    "https://github.com/$REPO_SLUG/releases/latest/download/phone-remote-linux-x86_64.tar.gz" \
    -o "$TAR_PATH"

  TAR_LIST="$(tar -tzf "$TAR_PATH")"
  if ! printf '%s\n' "$TAR_LIST" | grep -q "_pr_server\.$PY_TAG"; then
    echo ""
    echo "⚠️  Current release does not include a binary for Python $PY_VER yet." >&2
    echo "    Available builds:" >&2
    printf '%s\n' "$TAR_LIST" | grep -oE "_pr_server\.cpython-[0-9]+" | sort -u >&2 || true
    exit 1
  fi

  echo "→ Installing binaries & desktop integration …"
  sudo tar --no-same-owner -xzf "$TAR_PATH" -C /
  command -v gtk-update-icon-cache >/dev/null 2>&1 && sudo gtk-update-icon-cache -f -t /usr/share/icons/hicolor >/dev/null 2>&1 || true
  command -v update-desktop-database >/dev/null 2>&1 && sudo update-desktop-database /usr/share/applications >/dev/null 2>&1 || true

  # Open firewall ports on ufw or firewalld if active
  if command -v ufw >/dev/null 2>&1 && sudo ufw status 2>/dev/null | grep -qi "Status: active"; then
    sudo ufw allow 8765/tcp >/dev/null 2>&1 || true
    sudo ufw allow 8766/udp >/dev/null 2>&1 || true
    sudo ufw reload >/dev/null 2>&1 || true
    sudo touch /opt/phone-remote/.ufw_ok 2>/dev/null || true
  elif command -v firewall-cmd >/dev/null 2>&1 && sudo firewall-cmd --state >/dev/null 2>&1; then
    sudo firewall-cmd --permanent --add-port=8765/tcp >/dev/null 2>&1 || true
    sudo firewall-cmd --permanent --add-port=8766/udp >/dev/null 2>&1 || true
    sudo firewall-cmd --reload >/dev/null 2>&1 || true
  fi
fi

# Enable Wayland input access cleanly if running Wayland and user isn't in 'input' group yet
if [ "$SESSION" = "wayland" ] && [ -e /dev/uinput ] && ! id -nG "$USER" | grep -qw input; then
  echo "→ Granting Wayland mouse/keyboard permission (ydotool) …"
  echo 'KERNEL=="uinput", GROUP="input", MODE="0660"' | sudo tee /etc/udev/rules.d/99-uinput.rules >/dev/null
  sudo udevadm control --reload-rules
  sudo udevadm trigger /dev/uinput || true
  sudo usermod -aG input "$USER"
  echo "  (Note: Log out and back in once for Wayland mouse/keyboard control to activate.)"
fi

echo "→ Enabling background autostart service …"
SYSTEMD_PAGER= phone-remote-enable-service || true

echo "→ Launching Phone Remote Desktop App …"
nohup phone-remote-app >/dev/null 2>&1 &

echo ""
echo "══════════════════════════════════════════════════════════"
echo "  ✅ Phone Remote installed successfully!"
echo "══════════════════════════════════════════════════════════"
echo "  Open anytime : phone-remote-app  (or App Menu -> Phone Remote)"
echo "  Update later : phone-remote-update"
echo "  Uninstall    : see README"
