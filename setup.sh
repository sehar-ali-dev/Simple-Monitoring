#!/usr/bin/env bash
set -euo pipefail

echo "[INFO] Installing Netdata..."
wget -O /tmp/netdata-kickstart.sh https://get.netdata.cloud/kickstart.sh
sh /tmp/netdata-kickstart.sh --non-interactive --no-updates

echo "[INFO] Starting Netdata service..."
sudo service netdata start || true
echo "[SUCCESS] Netdata is ready at http://localhost:19999"
