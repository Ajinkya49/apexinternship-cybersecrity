# Penetration Testing Report — Task 4 (Exploitation & System Security)

**Author:** Ajinkya **Date:** `____`
**Scope:** `192.168.56.20` (Metasploitable2) only, tested from `192.168.56.10` (Kali), isolated Host-Only lab.
**Authorization:** Self-authorized training exercise, ApexPlanet internship, own lab systems only.

## 1. Executive summary
`____` (2–4 sentences: what was found, how it was exploited, overall risk, key fixes)

## 2. Methodology
Followed: Recon → Scanning → Exploitation → Post-Exploitation → Reporting (see [methodology](../pentest-methodology/methodology.md)). Recon/scanning reused from Task 2 dated `____`.

## 3. Findings
| # | Vulnerability | Service/Port | How found | Exploitation method | Access gained | Severity | Fix |
|---|----------------|--------------|-----------|----------------------|----------------|----------|-----|
| 1 | vsftpd 2.3.4 backdoor | FTP/21 | Nmap version scan (Task 2) | `exploit/unix/ftp/vsftpd_234_backdoor` | `____` (e.g. root shell) | Critical | Patch/remove vulnerable version |
| 2 | `____` | `____` | `____` | `____` | `____` | `____` | `____` |

## 4. Exploitation detail (Metasploit)
Command sequence used: `____`
Session obtained as: `____` Evidence: `T4-01`, `T4-02`

## 5. Reverse shell demonstration
Payload/listener setup used: `____` Result: `____` Evidence: `T4-03`

## 6. Post-exploitation
`sysinfo` output: `____`
`hashdump` output saved to: `password-attacks/metasploitable2-hashes.txt` (not reproduced in full here if sensitive-looking; summarized instead)

## 7. Password attacks
**Hydra result:** `____` (account/password found) Evidence: `T4-04`
**John the Ripper result:** `____` (which hashes cracked) Evidence: `T4-05`
**Fail2ban demo (if done):** `____` Evidence: `T4-06`

## 8. Social engineering / phishing awareness
No working phishing page was built (see [why](../social-engineering/phishing-awareness.md)). Awareness checklist reviewed: `____` Evidence: `T4-07`

## 9. Malware basics
Sample used: EICAR test file only. Static analysis findings: `____` Dynamic/AV detection result: `____`
Evidence: `T4-08`, `T4-09`

## 10. System hardening applied
| Control | Before | After |
|---------|--------|-------|
| Pending updates | `____` | `____` |
| Firewall default policy | `____` | `____` |
| Running services | `____` | `____` |
| SSH root login / password auth | `____` | `____` |
Evidence: `T4-10`–`T4-12`

## 11. Risk summary and recommendations
1. `____` (highest priority fix, tied to finding #1)
2. `____`
3. `____`

## 12. Limitations
Metasploitable2 is intentionally vulnerable; findings here demonstrate well-known, long-patched issues in a training context, not a real-world assessment. No destructive actions or persistence were used on the target.

## 13. Ethical-use declaration
All exploitation and attacks in this report targeted only systems I own in my isolated lab, with no real individuals or third-party systems involved at any point. Signed: `____`
