#!/usr/bin/env bash
# ir-report-helper.sh - READ-ONLY. Gathers the pieces a post-incident report
# needs (timestamps of first/last failed attempt, the attacker IP, whether
# a success followed) from a real auth.log, printed in one block you can
# paste into reports/Post-Incident-Report.md. Makes no changes.
#
# Usage: ./ir-report-helper.sh /var/log/auth.log <attacker-ip>
set -u
LOGFILE="${1:-/var/log/auth.log}"
IP="${2:-}"
[ -f "$LOGFILE" ] && [ -n "$IP" ] || { echo "Usage: $0 /var/log/auth.log <attacker-ip>"; exit 2; }

echo "== Post-incident report data for $IP, from $LOGFILE =="
echo "First failed attempt:"
grep "Failed password" "$LOGFILE" | grep "$IP" | head -n 1
echo "Last failed attempt:"
grep "Failed password" "$LOGFILE" | grep "$IP" | tail -n 1
echo "Total failed attempts from this IP:"
grep "Failed password" "$LOGFILE" | grep -c "$IP"
echo "Successful login from this IP (if any):"
grep "Accepted password" "$LOGFILE" | grep "$IP" || echo "  (none found)"
echo "Usernames targeted:"
grep "Failed password" "$LOGFILE" | grep "$IP" | grep -oE 'for [a-zA-Z0-9_]+' | sed 's/^for //' | sort -u
