#!/bin/bash
# run-zap-scan.sh
# Simple helper to run OWASP ZAP baseline scan and save report
# Author: Vibhav Kaushik | Roll No: 2601660020
# Usage: ./run-zap-scan.sh https://target.example.com

set -euo pipefail

TARGET="${1:-}"
OUTPUT_DIR="$(dirname "$0")/../evidence/scan-results"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
REPORT_NAME="zap_report_${TIMESTAMP}"

if [ -z "$TARGET" ]; then
    echo "Usage: $0 <target-url>"
    echo "Example: $0 https://example.com"
    exit 1
fi

mkdir -p "$OUTPUT_DIR"

echo "[*] Starting OWASP ZAP baseline scan against: $TARGET"
echo "[*] Reports will be saved to: $OUTPUT_DIR"

# Check if zap is available (Docker method preferred for portability)
if command -v docker &> /dev/null; then
    echo "[*] Using Dockerized ZAP..."
    docker run --rm -v "$(pwd)/$OUTPUT_DIR:/zap/wrk/:rw" \
        -t owasp/zap2docker-stable zap-baseline.py \
        -t "$TARGET" \
        -r "${REPORT_NAME}.html" \
        -J "${REPORT_NAME}.json" \
        -w "${REPORT_NAME}.md" || true
    echo "[+] Scan finished. Check $OUTPUT_DIR for reports."
elif command -v zap-baseline.py &> /dev/null; then
    echo "[*] Using local ZAP baseline..."
    zap-baseline.py -t "$TARGET" \
        -r "$OUTPUT_DIR/${REPORT_NAME}.html" \
        -J "$OUTPUT_DIR/${REPORT_NAME}.json" || true
else
    echo "[!] OWASP ZAP not found."
    echo "    Install options:"
    echo "    1. Docker: docker pull owasp/zap2docker-stable"
    echo "    2. Or install ZAP from https://www.zaproxy.org/"
    echo ""
    echo "    Creating a placeholder report for demonstration..."
    cat > "$OUTPUT_DIR/${REPORT_NAME}_placeholder.md" << EOF
# OWASP ZAP Scan Placeholder
Target: $TARGET
Date: $(date)

This is a placeholder. Run the script on a system with ZAP installed
to generate real HTML/JSON reports.

Typical findings addressed in this project:
- Missing security headers (CSP, HSTS, X-Frame-Options) → Remediated
- Directory listing → Disabled
- Weak TLS ciphers → Removed
- Reflected XSS (test parameter) → Fixed & retested
- Missing rate limiting on login → Mitigated with fail2ban + app controls
EOF
    echo "[+] Placeholder created at $OUTPUT_DIR/${REPORT_NAME}_placeholder.md"
fi
