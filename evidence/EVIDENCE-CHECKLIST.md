# Task 5 Evidence Checklist
No screenshots exist yet. Never fabricate evidence.

| ☐ | File | Capture | Guide |
|---|------|---------|-------|
| ☐ | `T5-01-implementation-summary.png` | Consolidated findings table (filled) | [implementation](../implementation/implementation.md) |
| ☐ | `T5-02-ir-detection.png` | `detect-bruteforce.sh` output against the real auth.log | [ir-simulation §1](../incident-response/ir-simulation.md#1-detect--find-the-attack-in-logs) |
| ☐ | `T5-03-ir-containment.png` | `contain-attacker.sh <ip>` applied + `status` confirming the block | [ir-simulation §2](../incident-response/ir-simulation.md#2-contain--stop-the-attackers-access) |
| ☐ | `T5-04-ir-eradication.png` | Password rotated, foothold check output | [ir-simulation §3](../incident-response/ir-simulation.md#3-eradicate--remove-any-resulting-foothold) |
| ☐ | `T5-05-ir-recovery.png` | SSH working again with new credential; old creds fail | [ir-simulation §4](../incident-response/ir-simulation.md#4-recover) |

Everything else (Nmap/OpenVAS/Wireshark/iptables/SQLi/XSS/CSRF/LFI/RFI/Burp/headers/Metasploit/Hydra/John/hardening screenshots) was already required in Tasks 2–4's own evidence checklists — this task doesn't duplicate them, it references them in the Capstone Report.

## Placeholder policy
If something can't be captured, leave the file absent and mark it "not done" in [requirements-matrix.md](../reports/requirements-matrix.md).
