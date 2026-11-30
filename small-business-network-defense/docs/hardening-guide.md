# System Hardening Guide

**Student:** Vibhav Kaushik | Roll No: 2601660020

## Objectives
Reduce the attack surface of Ubuntu servers used in the small business network by applying CIS-inspired baselines.

## Checklist

### 1. Network & Firewall
- [x] UFW enabled with default deny incoming
- [x] Allow only required ports (22, 80, 443, 51820)
- [x] Logging enabled for denied packets

### 2. SSH Hardening
- [x] PermitRootLogin no
- [x] PasswordAuthentication no
- [x] PubkeyAuthentication yes
- [x] Protocol 2 only
- [x] MaxAuthTries limited
- [x] Idle timeout configured

### 3. Account & Privilege Management
- [x] Strong password policy (or better: key-only + MFA)
- [x] Sudo restricted to necessary users
- [x] Unused accounts disabled or removed

### 4. Services
- [x] Unnecessary services disabled (telnet, ftp, rsh, etc.)
- [x] Only required packages installed

### 5. Auditing & Integrity
- [x] auditd installed and rules loaded
- [x] Privileged command execution logged
- [x] File integrity monitoring (AIDE recommended)

### 6. Updates
- [x] Unattended-upgrades for security patches enabled
- [x] Regular manual review of available updates

## How to Apply
```bash
sudo ./scripts/harden-ubuntu.sh
```

## Verification Commands
```bash
sudo ufw status verbose
sudo sshd -T | grep -E 'permitrootlogin|passwordauthentication'
sudo auditctl -l
systemctl list-unit-files | grep enabled
ss -tuln
```

## Evidence Location
- Firewall status → collected by `scripts/collect-evidence.sh`
- SSH config → `configs/sshd_config`
- Audit rules → `configs/auditd.rules`
- Sample logs → `logs/`
