#!/usr/bin/env bash
set -euo pipefail

echo "=== Installing Echo Show 8 (crown) unlock prerequisites ==="
sudo apt update
sudo apt install -y python3 python3-serial android-tools-adb android-tools-fastboot dos2unix unzip

echo "=== Disabling ModemManager so it doesn't grab /dev/ttyACM0 ==="
sudo systemctl stop ModemManager || true
sudo systemctl disable ModemManager || true

echo ""
echo "Ready! Next steps:"
echo "  1. Download & unzip amonet-crown from XDA into ~/Downloads/amonet-crown"
echo "  2. Run: cd ~/Downloads/amonet-crown && sudo ./bootrom-step.sh"
echo "  3. Short TP30 to ground and plug in USB + power when prompted"
echo "  4. After it reboots to Hacked Fastboot, run: sudo ./fastboot-step.sh"
