# Defense Report Summary

**Student:** Vibhav Kaushik | Roll No: 2601660020  
**Project:** Design and Defend a Small Business Network

## Executive Summary
A layered defense was designed and implemented for a realistic small-business network. The solution integrates threat mapping, system hardening, encryption, web vulnerability testing, and incident response. Controls produce verifiable logs and configuration evidence. A simulated incident confirmed detection and response capability.

## Controls Implemented
| Module                    | Key Controls                                      | Evidence                     |
|---------------------------|---------------------------------------------------|------------------------------|
| Threat Mapping            | Asset inventory, ATT&CK mapping, risk register    | docs/threat-model.md         |
| System Hardening          | UFW, SSH hardening, auditd, unattended-upgrades   | scripts/ + configs/          |
| Encryption                | TLS 1.2/1.3, WireGuard, LUKS guidance             | configs/nginx-tls.conf etc.  |
| Web Vulnerability Testing | OWASP ZAP workflow, remediation tracking          | scripts/run-zap-scan.sh      |
| Logging & Monitoring      | rsyslog, auditd, fail2ban, sample logs            | logs/ directory              |
| Incident Response         | Playbook + simulated timeline                     | docs/ir-playbook.md          |

## Residual Risks
- Zero-day vulnerabilities in public-facing applications
- Sophisticated phishing leading to session hijacking
- Insider threats
- Supply-chain risks in third-party components

These are accepted at the current maturity level and are recommended for future mitigation (EDR, advanced SIEM, continuous training).

## Conclusion
The implemented controls significantly reduce the likelihood and impact of common attacks against a small business network while remaining practical to operate. The repository and accompanying PDF report provide complete evidence for evaluation.
