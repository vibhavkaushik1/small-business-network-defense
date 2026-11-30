#!/bin/bash
# ufw-rules.sh – Standalone firewall configuration
# Author: Vibhav Kaushik | Roll No: 2601660020

set -euo pipefail

echo "[*] Applying UFW rules for small business network..."

ufw --force reset
ufw default deny incoming
ufw default allow outgoing

# Management
ufw allow 22/tcp comment 'SSH - key authentication only'

# Public web
ufw allow 80/tcp comment 'HTTP - redirect to HTTPS'
ufw allow 443/tcp comment 'HTTPS'

# Remote access
ufw allow 51820/udp comment 'WireGuard VPN'

# Optional: allow syslog from internal agents (adjust interface/source as needed)
# ufw allow from 10.0.0.0/24 to any port 1514 comment 'Wazuh/syslog'

ufw --force enable
ufw status verbose

echo "[+] UFW configured and enabled."
