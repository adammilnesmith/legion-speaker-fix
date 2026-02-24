#!/bin/bash
set -euo pipefail

if [ "$(id -u)" -ne 0 ]; then
    echo "ERROR: Must run as root (sudo ./uninstall.sh)" >&2
    exit 1
fi

echo "Uninstalling TAS2781 speaker fix..."

systemctl stop tas2781-fix.service 2>/dev/null || true
systemctl stop tas2781-resume.service 2>/dev/null || true
systemctl disable tas2781-fix.service tas2781-resume.service 2>/dev/null || true

rm -f /usr/local/bin/tas2781-fix
rm -f /etc/systemd/system/tas2781-fix.service
rm -f /etc/systemd/system/tas2781-resume.service

systemctl daemon-reload

echo "Uninstalled. Reboot to restore default power management behavior."
