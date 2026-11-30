#!/bin/bash
# collect-evidence.sh
# Gather system status and recent logs for the defense report
# Author: Vibhav Kaushik | Roll No: 2601660020
# Usage: sudo ./collect-evidence.sh

set -euo pipefail

EVIDENCE_DIR="$(dirname "$0")/../evidence"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
OUT_DIR="${EVIDENCE_DIR}/collected_${TIMESTAMP}"

mkdir -p "$OUT_DIR"

echo "[*] Collecting evidence into $OUT_DIR"

# Firewall status
echo "[*] UFW status..."
ufw status verbose > "$OUT_DIR/ufw_status.txt" 2>&1 || echo "UFW not active" > "$OUT_DIR/ufw_status.txt"

# Listening ports
echo "[*] Listening ports..."
ss -tuln > "$OUT_DIR/listening_ports.txt"

# SSH configuration summary
echo "[*] SSH hardening check..."
sshd -T 2>/dev/null | grep -E 'permitrootlogin|passwordauthentication|pubkeyauthentication|maxauthtries' > "$OUT_DIR/sshd_effective.txt" || true

# fail2ban status
echo "[*] fail2ban status..."
fail2ban-client status > "$OUT_DIR/fail2ban_status.txt" 2>&1 || echo "fail2ban not running" > "$OUT_DIR/fail2ban_status.txt"
fail2ban-client status sshd > "$OUT_DIR/fail2ban_sshd.txt" 2>&1 || true

# Recent auth failures
echo "[*] Recent authentication events..."
grep -E "Failed password|Accepted publickey|Ban" /var/log/auth.log 2>/dev/null | tail -100 > "$OUT_DIR/auth_recent.txt" || true

# Audit summary
echo "[*] Audit rules and recent events..."
auditctl -l > "$OUT_DIR/audit_rules.txt" 2>&1 || true
ausearch -ts recent -m USER_CMD,SYSCALL 2>/dev/null | tail -50 > "$OUT_DIR/audit_recent.txt" || true

# System info
echo "[*] System information..."
uname -a > "$OUT_DIR/system_info.txt"
uptime >> "$OUT_DIR/system_info.txt"
df -h >> "$OUT_DIR/system_info.txt"

# Package status (security updates)
echo "[*] Pending security updates (if any)..."
apt list --upgradable 2>/dev/null | grep -i security > "$OUT_DIR/security_updates.txt" || echo "None or unable to check" > "$OUT_DIR/security_updates.txt"

echo ""
echo "[+] Evidence collection complete."
echo "    Location: $OUT_DIR"
echo "    You can copy relevant files into evidence/screenshots or evidence/scan-results as needed."
ls -la "$OUT_DIR"
