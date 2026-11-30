# Network Architecture

**Student:** Vibhav Kaushik | Roll No: 2601660020

## Logical Architecture

```
Internet
   │
   ▼
[Edge Firewall / WAF]
   │  - TLS termination
   │  - Rate limiting
   │  - Basic geo / IP filtering
   │
   ├── Public Web Tier (DMZ)
   │     └── Nginx + Application
   │
   ├── Internal LAN
   │     ├── File / Authentication Server
   │     ├── Employee Workstations
   │     └── Log Collector (rsyslog / Wazuh agent)
   │
   └── Remote Access
         └── WireGuard VPN Gateway (+ MFA recommended)
```

## Trust Boundaries
1. **Internet → Edge** : Untrusted. All traffic inspected and filtered.
2. **Edge → DMZ** : Limited services only (80/443). No direct access to internal LAN.
3. **DMZ → Internal** : Strictly controlled; only necessary application backends allowed.
4. **Remote Users → Internal** : Only through authenticated WireGuard tunnel.

## Design Principles
- **Least Privilege** – Services and users receive minimum required permissions.
- **Segmentation** – Public services isolated from internal assets.
- **Defense in Depth** – Multiple layers (network, host, application, encryption, logging).
- **Secure by Default** – Default-deny firewalls, strong cryptography, key-based SSH.
- **Visibility** – Comprehensive logging of authentication, network, and host events.
- **Recoverability** – Tested backups and documented recovery steps.

## Key Ports Allowed

| Port      | Protocol | Service          | Zone          |
|-----------|----------|------------------|---------------|
| 22        | TCP      | SSH (key only)   | Management    |
| 80        | TCP      | HTTP (redirect)  | Public        |
| 443       | TCP      | HTTPS            | Public        |
| 51820     | UDP      | WireGuard        | Remote Access |
| 1514      | TCP/UDP  | Wazuh / syslog   | Internal      |

All other inbound ports are denied by default.
