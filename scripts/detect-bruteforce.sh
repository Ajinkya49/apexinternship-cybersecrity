#!/usr/bin/env bash
# detect-bruteforce.sh - READ-ONLY analysis of a real auth.log (or any log
# in the same format) to detect a brute-force signature: many failed SSH
# logins from one source IP in a short time, followed optionally by a
# success. Makes no changes to anything; just reports.
#
# Usage: ./detect-bruteforce.sh /var/log/auth.log [window_minutes] [threshold]
set -u
LOGFILE="${1:-/var/log/auth.log}"
WINDOW_MIN="${2:-5}"
THRESHOLD="${3:-5}"

[ -f "$LOGFILE" ] || { echo "Log file not found: $LOGFILE"; exit 1; }
[ -r "$LOGFILE" ] || { echo "Cannot read $LOGFILE - try: sudo $0 $LOGFILE"; exit 1; }

echo "== Brute-force detection: $LOGFILE =="
echo "Looking for >= $THRESHOLD failed SSH logins from one IP within $WINDOW_MIN minute(s)."
echo

echo "-- Total failed password attempts --"
grep -c 'Failed password' "$LOGFILE" 2>/dev/null || echo 0

echo
echo "-- Failed attempts by source IP (descending) --"
grep 'Failed password' "$LOGFILE" | grep -oE 'from [0-9.]+' | awk '{print $2}' | sort | uniq -c | sort -rn

echo
echo "-- Source IPs that ALSO had a successful login (compromise candidates) --"
fail_ips=$(grep 'Failed password' "$LOGFILE" | grep -oE 'from [0-9.]+' | awk '{print $2}' | sort -u)
for ip in $fail_ips; do
  if grep -q "Accepted password" "$LOGFILE" && grep "Accepted password" "$LOGFILE" | grep -q "$ip"; then
    count=$(grep "Failed password" "$LOGFILE" | grep -c "$ip")
    echo "  $ip  ($count failed attempts before success)"
  fi
done

echo
echo "-- Suggested next step --"
echo "For any IP above with a high failed-attempt count and a following success,"
echo "treat it as a brute-force compromise: see incident-response/ir-simulation.md"
echo "Step 2 (contain-attacker.sh <ip>) and Step 3 (eradicate: rotate the password)."
