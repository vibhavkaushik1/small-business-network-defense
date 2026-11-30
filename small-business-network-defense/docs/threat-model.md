# Threat Model

**Student:** Vibhav Kaushik | Roll No: 2601660020

## 1. Asset Inventory

| Asset                    | Type              | Sensitivity     | Location          |
|--------------------------|-------------------|-----------------|-------------------|
| Public Web Server        | Ubuntu + Nginx    | High (public)   | DMZ               |
| Customer Portal App      | Web Application   | Confidential    | DMZ               |
| File / Auth Server       | Linux             | Confidential    | Internal LAN      |
| Employee Workstations    | Windows / Linux   | Internal        | Internal LAN      |
| Remote Access Gateway    | WireGuard         | High            | Edge              |
| Log Collector            | Wazuh / rsyslog   | Internal        | Internal LAN      |
| Backups                  | Encrypted         | Critical        | Offline / Offsite |

## 2. Data Classification
- **Public**: Marketing pages, product information
- **Internal**: Employee documents, internal communications
- **Confidential**: Customer data, credentials, financial records
- **Critical**: Backups, private keys, authentication databases

## 3. Attack Surface
- Public HTTP/HTTPS endpoints
- SSH management interface (restricted)
- VPN endpoint (UDP 51820)
- Authentication forms and session cookies
- File upload functionality (if present)

## 4. Primary Threats (MITRE ATT&CK Mapping)

| Threat                        | Tactic              | Technique ID & Name                          | Priority |
|-------------------------------|---------------------|----------------------------------------------|----------|
| Web application exploit       | Initial Access      | T1190 – Exploit Public-Facing Application    | High     |
| Credential stuffing / brute force | Credential Access | T1110 – Brute Force                          | High     |
| Phishing / compromised account| Initial Access      | T1566 – Phishing                             | High     |
| Lateral movement              | Lateral Movement    | T1021 – Remote Services                      | Medium   |
| Ransomware                    | Impact              | T1486 – Data Encrypted for Impact            | High     |
| Data exfiltration             | Exfiltration        | T1041 – Exfiltration Over C2 Channel         | Medium   |
| Privilege escalation          | Privilege Escalation| T1548 – Abuse Elevation Control Mechanism    | Medium   |

## 5. Risk Prioritization
Risks are ranked using Likelihood × Impact. High-priority items receive the strongest controls (WAF/hardening, MFA, encryption, monitoring, and tested backups).

## 6. Control Mapping Summary
- **Prevent Initial Access**: Hardening, vulnerability testing, WAF/rate limiting, MFA
- **Detect Credential Attacks**: fail2ban, auditd, centralized logs
- **Limit Lateral Movement**: Network segmentation, host firewalls, least privilege
- **Protect Data**: TLS, WireGuard, full-disk encryption, encrypted backups
- **Respond & Recover**: IR playbook, logging evidence, restore procedures
