#!/usr/bin/env bash
# hardening-checklist.sh - READ-ONLY audit of the current machine's patch
# status, firewall status and running services. Makes no changes. Run
# before and after Step 6 to compare.
set -u
echo "== Pending updates =="
apt list --upgradable 2>/dev/null | tail -n +2 | wc -l
echo "== Firewall status (ufw) =="
command -v ufw >/dev/null 2>&1 && sudo ufw status verbose || echo "ufw not installed"
echo "== Running services (count) =="
systemctl list-units --type=service --state=running --no-legend 2>/dev/null | wc -l
echo "== SSH root login / password auth settings =="
grep -E '^PermitRootLogin|^PasswordAuthentication' /etc/ssh/sshd_config 2>/dev/null || echo "sshd_config not readable"
echo "Done. This script changed nothing - it only reports current state."
