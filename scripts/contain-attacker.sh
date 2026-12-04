#!/usr/bin/env bash
# contain-attacker.sh - blocks ONE specific IP address (found via
# detect-bruteforce.sh) using a dedicated, clearly-labeled iptables chain.
# Reversible with 'status'/'cleanup'. Run on the machine that was attacked
# (the one whose auth.log showed the brute force).
#
# Usage: sudo ./contain-attacker.sh <attacker-ip>
#        sudo ./contain-attacker.sh status
#        sudo ./contain-attacker.sh cleanup
set -u
CHAIN="IR-CONTAIN"
ARG="${1:-}"

[ "$(id -u)" -eq 0 ] || { echo "Run with sudo."; exit 1; }
command -v iptables >/dev/null 2>&1 || { echo "iptables not found."; exit 1; }

ensure_chain() {
  iptables -L "$CHAIN" -n >/dev/null 2>&1 || iptables -N "$CHAIN"
  iptables -C INPUT -j "$CHAIN" 2>/dev/null || iptables -I INPUT 1 -j "$CHAIN"
}

case "$ARG" in
  status)
    iptables -L "$CHAIN" -n -v --line-numbers 2>/dev/null || echo "(chain $CHAIN does not exist - nothing contained yet)"
    ;;
  cleanup)
    while iptables -D INPUT -j "$CHAIN" 2>/dev/null; do :; done
    iptables -F "$CHAIN" 2>/dev/null; iptables -X "$CHAIN" 2>/dev/null
    echo "Containment rules removed."
    ;;
  "")
    echo "Usage: sudo $0 <attacker-ip> | status | cleanup"; exit 2 ;;
  *)
    IP="$ARG"
    [[ "$IP" =~ ^[0-9]{1,3}(\.[0-9]{1,3}){3}$ ]] || { echo "Refusing: '$IP' is not a plain IPv4 address."; exit 2; }
    ensure_chain
    iptables -A "$CHAIN" -s "$IP" -j DROP
    echo "Containment applied: all traffic from $IP is now dropped."
    echo "Verify with: sudo $0 status"
    echo "Remember: this is a reactive measure. Eradicate the compromised"
    echo "credential (see ir-simulation.md Step 3) - blocking an IP alone"
    echo "does not fix a weak/stolen password."
    ;;
esac
