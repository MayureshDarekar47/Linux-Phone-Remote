#!/usr/bin/env bash
# Phone Remote — Public Linux 1-Command Installer
# Downloads the latest protected Linux package from GitHub Releases and sets it up cleanly.
set -euo pipefail

REPO_SLUG="MayureshDarekar47/Linux-Phone-Remote"
TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

echo "══════════════════════════════════════════════════════════"
echo "  Phone Remote — Linux Installer"
echo "══════════════════════════════════════════════════════════"

if ! command -v apt-get >/dev/null 2>&1 || ! command -v dpkg >/dev/null 2>&1; then
  echo "Error: Only Debian/Ubuntu-based distros (.deb) are supported by this installer." >&2
  exit 1
fi

ARCH="$(dpkg --print-architecture 2>/dev/null || uname -m)"
if [ "$ARCH" != "amd64" ] && [ "$ARCH" != "x86_64" ]; then
  echo "Error: Unsupported architecture '$ARCH' (x86_64/amd64 required)." >&2
  exit 1
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "→ Installing curl …"
  sudo apt-get update -qq && sudo apt-get install -y curl
fi

PY_VER="$(python3 -c 'import sys; print(f"{sys.version_info.major}.{sys.version_info.minor}")' 2>/dev/null || echo unknown)"
echo "  Detected Python  : $PY_VER"
DEB_PATH="$TMPDIR/phone-remote-linux.deb"

echo "→ Downloading latest Phone Remote package …"
curl -fL --progress-bar \
  "https://github.com/$REPO_SLUG/releases/latest/download/phone-remote-linux.deb" \
  -o "$DEB_PATH"

# Verify downloaded package includes native binary matching host Python version
PY_TAG="cpython-$(printf '%s' "$PY_VER" | tr -d '.')"
DEB_LIST="$(dpkg-deb -c "$DEB_PATH")"
if ! printf '%s\n' "$DEB_LIST" | grep -q "_pr_server\.$PY_TAG"; then
  echo ""
  echo "⚠️  Current release does not include a binary for Python $PY_VER yet." >&2
  echo "    Available builds:" >&2
  printf '%s\n' "$DEB_LIST" | grep -oE "_pr_server\.cpython-[0-9]+" | sort -u >&2 || true
  exit 1
fi

echo "→ Installing package and dependencies …"
sudo apt-get update -qq
sudo apt-get install -y "$DEB_PATH"

# Enable Wayland input access cleanly if running Wayland and /dev/uinput isn't writable yet
if [ "${XDG_SESSION_TYPE:-}" = "wayland" ] || [ -n "${WAYLAND_DISPLAY:-}" ]; then
  if [ -e /dev/uinput ] && ! id -nG "$USER" | grep -qw input; then
    echo "→ Granting Wayland mouse/keyboard permission (ydotool) …"
    echo 'KERNEL=="uinput", GROUP="input", MODE="0660"' | sudo tee /etc/udev/rules.d/99-uinput.rules >/dev/null
    sudo udevadm control --reload-rules
    sudo udevadm trigger /dev/uinput || true
    sudo usermod -aG input "$USER"
    echo "  (Note: Log out and back in once for Wayland mouse/keyboard control to activate.)"
  fi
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
echo "  Uninstall    : sudo apt remove --purge -y phone-remote"
