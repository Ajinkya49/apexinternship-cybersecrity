# Post-Incident Report — SSH Brute-Force (Task 5 IR Simulation)

**Author:** Ajinkya **Date:** `____`
**Note:** This incident is real within my lab — it is the Hydra SSH brute force I ran in Task 4, analyzed here from the defender's side.

## 1. Incident summary
| Field | Value |
|-------|-------|
| Affected system | `____` (e.g. `192.168.56.20`) |
| Attack type | SSH brute force (credential guessing) |
| Attacker source IP | `____` (from `detect-bruteforce.sh` / `ir-report-helper.sh`) |
| Detection time | `____` |
| First malicious log entry | `____` |
| Compromise confirmed | `____` (account + time of `Accepted password`) |

## 2. Timeline
| Time | Event |
|------|-------|
| `____` | First failed login attempt observed |
| `____` | Failed attempts continue (count: `____`) |
| `____` | Successful login — account compromised |
| `____` | Detected via log analysis (`detect-bruteforce.sh`) |
| `____` | Contained (`contain-attacker.sh <ip>`) |
| `____` | Eradicated (password rotated / account checked for footholds) |
| `____` | Recovery confirmed (service healthy, new credential required) |

## 3. Detection
Method: `grep`-based `auth.log` analysis via `detect-bruteforce.sh`. Output: `____` (paste the script's summary, not the full raw log).

## 4. Containment
Action taken: `____` (e.g. `sudo contain-attacker.sh 192.168.56.10`) Result: `____`

## 5. Eradication
Account(s) affected: `____` Password rotated: ☐ yes Footholds checked (authorized_keys, cron, processes, payload files): `____` found / none found

## 6. Recovery
Service status after fix: `____` Re-test with old credentials: `____` (should fail)

## 7. Root cause
`____` (weak/default password on the affected account, no rate limiting, no account lockout)

## 8. Lessons learned and recommendations
1. `____` (e.g. disable password auth, enforce key-based SSH)
2. `____` (e.g. deploy fail2ban / rate limiting — see [Task 4](../../Task-4/password-attacks/password-attacks-guide.md#4-mitigation-to-demonstratedescribe))
3. `____` (e.g. centralize log monitoring/alerting so detection isn't manual/after-the-fact)

## 9. Ethical-use note
This incident was self-caused in my own isolated lab for training purposes (Task 4's authorized Hydra exercise), not a real external attack. Signed: `____`
