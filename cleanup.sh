#!/usr/bin/env bash
set -euo pipefail

echo "[INFO] Stopping Netdata..."
sudo service netdata stop || true

echo "[INFO] Removing Netdata..."
if [ -x /usr/libexec/netdata/netdata-uninstaller.sh ]; then
    sudo /usr/libexec/netdata/netdata-uninstaller.sh --yes --force
elif [ -f /tmp/netdata-kickstart.sh ]; then
    sh /tmp/netdata-kickstart.sh --uninstall --non-interactive
else
    echo "[WARNING] Uninstaller not found. Please remove Netdata packages manually."
fi

echo "[SUCCESS] Cleanup complete."
