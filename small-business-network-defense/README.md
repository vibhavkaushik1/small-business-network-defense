# Small Business Network Defense Capstone

**Student:** Vibhav Kaushik  
**Roll Number:** 2601660020  
**Project Title:** Design and Defend a Small Business Network  
**Modules:** Threat Mapping • System Hardening • Encryption • Web Vulnerability Testing • Incident Response

---

## Overview

This repository contains a complete, practical design and defense implementation for a small business network (approx. 15–25 employees). The solution demonstrates realistic security controls, logged evidence, and a structured defense process suitable for academic evaluation.

### Key Features
- Segmented network architecture (DMZ / Internal LAN / Remote Access)
- CIS-inspired system hardening scripts
- TLS + WireGuard encryption
- OWASP ZAP web vulnerability testing workflow
- Centralized logging (rsyslog, auditd, fail2ban)
- Incident Response playbook + simulated incident
- Full documentation and sample evidence

---

## Repository Structure

```
small-business-network-defense/
├── README.md                          # This file – overview & execution steps
├── docs/
│   ├── threat-model.md                # Asset inventory + ATT&CK mapping
│   ├── architecture.md                # Network design & principles
│   ├── hardening-guide.md             # Hardening steps & checklist
│   ├── ir-playbook.md                 # Incident Response procedures
│   └── defense-report.md              # Summary defense report
├── configs/
│   ├── nginx-tls.conf                 # Secure Nginx TLS configuration
│   ├── ufw-rules.sh                   # Firewall rules
│   ├── auditd.rules                   # Audit daemon rules
│   ├── sshd_config                    # Hardened SSH configuration
│   ├── wireguard/
│   │   ├── wg0-server.conf            # Server example (keys redacted)
│   │   └── client.conf.example
│   └── fail2ban/
│       └── jail.local                 # fail2ban configuration
├── scripts/
│   ├── harden-ubuntu.sh               # Automated baseline hardening
│   ├── run-zap-scan.sh                # OWASP ZAP automation helper
│   ├── collect-evidence.sh            # Gather logs & status for report
│   └── generate-report.sh             # Helper to package evidence
├── logs/                              # Sample sanitized logs (evidence)
│   ├── auth.log
│   ├── fail2ban.log
│   ├── audit.log
│   └── access.log
├── evidence/
│   ├── screenshots/                   # Place real screenshots here
│   └── scan-results/                  # ZAP / Nikto reports
└── .gitignore
```

---

## Quick Start – How to Execute

### Prerequisites
- Ubuntu 22.04 / 24.04 Server (recommended) or Debian-based VM
- Root or sudo privileges
- Internet access (for packages and Let's Encrypt if used)
- Optional: OWASP ZAP installed for vulnerability scanning

### 1. Clone the Repository
```bash
git clone https://github.com/<your-username>/small-business-network-defense.git
cd small-business-network-defense
```

### 2. Apply System Hardening
```bash
chmod +x scripts/harden-ubuntu.sh
sudo ./scripts/harden-ubuntu.sh
```
This script:
- Configures UFW firewall (default deny)
- Hardens SSH (key-only, no root login)
- Enables and loads auditd rules
- Installs unattended-upgrades

### 3. Deploy Firewall Rules (if not using the full harden script)
```bash
sudo bash configs/ufw-rules.sh
```

### 4. Configure Nginx with TLS
Copy the provided configuration and obtain certificates (Let's Encrypt recommended):
```bash
sudo cp configs/nginx-tls.conf /etc/nginx/sites-available/default
# Adjust server_name and certificate paths
sudo nginx -t && sudo systemctl reload nginx
```

### 5. Set up WireGuard (Remote Access)
```bash
# Install
sudo apt install wireguard

# Generate keys (example)
wg genkey | tee privatekey | wg pubkey > publickey

# Use configs/wireguard/ as templates (replace keys)
sudo cp configs/wireguard/wg0-server.conf /etc/wireguard/wg0.conf
sudo systemctl enable --now wg-quick@wg0
```

### 6. Run Web Vulnerability Scan
```bash
chmod +x scripts/run-zap-scan.sh
./scripts/run-zap-scan.sh http://your-target-url
```
Reports are saved under `evidence/scan-results/`.

### 7. Collect Evidence for Report
```bash
chmod +x scripts/collect-evidence.sh
sudo ./scripts/collect-evidence.sh
```
This gathers current firewall status, listening ports, recent auth logs, and audit summary into the `evidence/` folder.

### 8. Review Documentation
All design decisions, threat model, hardening checklist, and IR playbook are in the `docs/` folder.

---

## Sample Logs (Evidence)

The `logs/` directory contains sanitized example logs demonstrating:
- Failed SSH login attempts and automatic ban by fail2ban
- Successful key-based authentication
- Privileged command execution captured by auditd
- Web access patterns

These serve as proof of detection and logging controls.

---

## Incident Response Simulation

A controlled simulation was performed (see `docs/ir-playbook.md` and the main PDF report):
1. Credential stuffing against SSH → detected & banned by fail2ban
2. Suspicious file upload attempt → identified in access logs
3. Containment → IP block + temporary isolation
4. Eradication & Recovery → clean restore + patching

Full timeline and lessons learned are documented in the defense report.

---

## How to Submit

1. **GitHub**
   - Create a new public (or private as required) repository
   - Push this entire folder with regular commits showing progressive work
   - Ensure the README is clear and the link is accessible to faculty

2. **ZOSIMA**
   - Upload the PDF report: `Small_Business_Network_Defense_Capstone_Vibhav_Kaushik.pdf`
   - Include the GitHub repository link in the submission form / document

---

## Author

**Vibhav Kaushik**  
Roll No: **2601660020**

This project is submitted as an academic capstone. All configurations and scripts are provided for educational demonstration.

---

## License

This repository is for academic evaluation purposes. You may reuse the structure and scripts with attribution.
