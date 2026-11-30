# Incident Response Playbook

**Student:** Vibhav Kaushik | Roll No: 2601660020

## Purpose
Provide clear, repeatable steps for detecting, containing, eradicating, and recovering from security incidents in the small business network.

## Phases

### 1. Preparation
- Maintain up-to-date asset inventory and network diagrams
- Ensure logging (auth, audit, web, firewall) is active and centralized
- Verify backups are recent and restorable
- Keep contact list (IT lead, management, external support)
- Test this playbook periodically

### 2. Identification
- Triage alerts from fail2ban, Wazuh, or log review
- Correlate timestamps across auth.log, access.log, audit.log
- Determine scope: single host, multiple hosts, data affected?
- Assign severity (Low / Medium / High / Critical)

### 3. Containment
**Short-term:**
- Ban malicious IP addresses (`fail2ban` or manual `ufw deny`)
- Disable compromised user accounts
- Isolate affected host from network if necessary

**Long-term:**
- Apply temporary tighter firewall rules
- Increase monitoring verbosity

### 4. Eradication
- Remove malware / web shells / unauthorized accounts
- Patch the exploited vulnerability
- Reset credentials for affected accounts
- Verify system integrity (AIDE / package verification)

### 5. Recovery
- Restore from known-good backups if integrity is questionable
- Re-enable services gradually
- Monitor closely for re-infection
- Confirm business functions are restored

### 6. Lessons Learned
- Write post-incident report (timeline, root cause, impact, actions)
- Update hardening rules, detection signatures, and this playbook
- Communicate findings to stakeholders
- Schedule follow-up review

## Simulated Incident Example (Used in Capstone)

**Scenario:** Credential stuffing against SSH + attempted web shell upload

| Time     | Event                                              | Action Taken                          |
|----------|----------------------------------------------------|---------------------------------------|
| 14:22:11 | Multiple failed SSH logins from 203.0.113.45      | Detected in auth.log                  |
| 14:22:18 | fail2ban bans the source IP                        | Automatic containment                 |
| 14:35:42 | Suspicious POST to upload endpoint                 | Observed in access.log                |
| 14:36:05 | Analyst isolates web server segment                | Manual containment                    |
| 14:40:18 | Web shell identified and quarantined               | Eradication begins                    |
| 14:55:00 | Vulnerability patched, clean backup restored       | Recovery                              |
| 15:10:00 | Services returned to production                    | Monitoring heightened                 |

**Root Cause:** Weak rate limiting on authentication + insufficient input validation on upload.  
**Improvements:** Stricter application rate limiting + additional WAF rules + enhanced file upload checks.

## Evidence Collection Commands
```bash
# Recent failed logins
sudo grep "Failed password" /var/log/auth.log | tail -50

# fail2ban status
sudo fail2ban-client status sshd

# Audit privileged commands
sudo ausearch -k privileged | tail -20

# Web access anomalies
sudo grep -E "POST|PUT| 404| 500" /var/log/nginx/access.log | tail -50
```
