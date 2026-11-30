#!/bin/bash
# harden-ubuntu.sh
# Baseline hardening script for Ubuntu Server (Capstone Project)
# Author: Vibhav Kaushik | Roll No: 2601660020
# Usage: sudo ./harden-ubuntu.sh

set -euo pipefail

echo "[*] Starting Ubuntu baseline hardening..."

# 1. Update package lists
apt-get update -y

# 2. Install essential security packages
DEBIAN_FRONTEND=noninteractive apt-get install -y \
    ufw fail2ban auditd audispd-plugins unattended-upgrades aide

# 3. Configure UFW (default deny)
echo "[*] Configuring UFW firewall..."
ufw default deny incoming
ufw default allow outgoing
ufw allow 22/tcp comment 'SSH'
ufw allow 80/tcp comment 'HTTP'
ufw allow 443/tcp comment 'HTTPS'
ufw allow 51820/udp comment 'WireGuard'
ufw --force enable
ufw status verbose

# 4. Harden SSH
echo "[*] Hardening SSH configuration..."
SSHD_CONFIG="/etc/ssh/sshd_config"
cp "$SSHD_CONFIG" "${SSHD_CONFIG}.bak.$(date +%F)"

# Apply secure settings
sed -i 's/^#*PermitRootLogin.*/PermitRootLogin no/' "$SSHD_CONFIG"
sed -i 's/^#*PasswordAuthentication.*/PasswordAuthentication no/' "$SSHD_CONFIG"
sed -i 's/^#*PubkeyAuthentication.*/PubkeyAuthentication yes/' "$SSHD_CONFIG"
sed -i 's/^#*ChallengeResponseAuthentication.*/ChallengeResponseAuthentication no/' "$SSHD_CONFIG"
sed -i 's/^#*UsePAM.*/UsePAM yes/' "$SSHD_CONFIG"
sed -i 's/^#*X11Forwarding.*/X11Forwarding no/' "$SSHD_CONFIG"
sed -i 's/^#*MaxAuthTries.*/MaxAuthTries 3/' "$SSHD_CONFIG"
sed -i 's/^#*ClientAliveInterval.*/ClientAliveInterval 300/' "$SSHD_CONFIG"
sed -i 's/^#*ClientAliveCountMax.*/ClientAliveCountMax 2/' "$SSHD_CONFIG"

# Ensure Protocol 2
grep -q "^Protocol" "$SSHD_CONFIG" || echo "Protocol 2" >> "$SSHD_CONFIG"

systemctl restart ssh
echo "[+] SSH hardened and restarted"

# 5. Load audit rules
echo "[*] Configuring auditd..."
if [ -f "$(dirname "$0")/../configs/auditd.rules" ]; then
    cp "$(dirname "$0")/../configs/auditd.rules" /etc/audit/rules.d/hardening.rules
    augenrules --load || true
    systemctl enable auditd
    systemctl restart auditd
    echo "[+] auditd rules loaded"
else
    echo "[!] auditd.rules not found – skipping custom rules"
fi

# 6. Enable unattended security upgrades
echo "[*] Enabling unattended-upgrades..."
dpkg-reconfigure -f noninteractive unattended-upgrades || true

# 7. Basic fail2ban enable
systemctl enable fail2ban
systemctl restart fail2ban

echo ""
echo "[+] Hardening complete."
echo "    - UFW is active with default deny"
echo "    - SSH: root login disabled, password auth disabled"
echo "    - auditd and fail2ban are running"
echo "    - Review logs/ and run scripts/collect-evidence.sh for evidence"
echo ""
echo "IMPORTANT: Ensure you have SSH key access before closing this session!"
