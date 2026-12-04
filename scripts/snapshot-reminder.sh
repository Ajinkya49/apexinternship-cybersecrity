#!/usr/bin/env bash
# snapshot-reminder.sh - a gate script. Run this before any exploitation or
# password-attack step; it does nothing destructive itself, it just forces
# an explicit confirmation that you've taken VM snapshots, since Metasploit
# and Hydra can crash/lock fragile training VMs.
set -u
echo "Pre-flight check for Task 4 exploitation steps."
echo "This script performs no actions - it only confirms your own checklist."
read -r -p "Have you taken a snapshot of Metasploitable2? (yes/no): " a
read -r -p "Have you taken a snapshot of Kali? (yes/no): " b
read -r -p "Is Kali's NAT adapter disconnected (except for installs)? (yes/no): " c
if [[ "$a" == "yes" && "$b" == "yes" && "$c" == "yes" ]]; then
  echo "OK - proceed with the next step's guide."
else
  echo "Stop: take the snapshots / disconnect NAT first, then re-run this."
  exit 1
fi
