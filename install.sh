#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

if [ "$(id -u)" -ne 0 ]; then
    echo "ERROR: Must run as root (sudo ./install.sh)" >&2
    exit 1
fi

echo "Installing TAS2781 speaker fix..."

# Install the fix script
install -m 755 "$SCRIPT_DIR/tas2781-fix" /usr/local/bin/tas2781-fix

# Install systemd units
install -m 644 "$SCRIPT_DIR/tas2781-fix.service" /etc/systemd/system/tas2781-fix.service
install -m 644 "$SCRIPT_DIR/tas2781-resume.service" /etc/systemd/system/tas2781-resume.service

# Reload and enable
systemctl daemon-reload
systemctl enable tas2781-fix.service tas2781-resume.service

# Apply fix immediately
echo
echo "Applying fix now..."
/usr/local/bin/tas2781-fix

echo
echo "Installed and enabled:"
echo "  /usr/local/bin/tas2781-fix"
echo "  /etc/systemd/system/tas2781-fix.service (boot)"
echo "  /etc/systemd/system/tas2781-resume.service (resume)"
echo
echo "Speakers should be working now. The fix will persist across reboots and suspend/resume."
