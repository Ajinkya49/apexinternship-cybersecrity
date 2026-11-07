# Task 4 Evidence Checklist
No screenshots exist yet. Never fabricate evidence — capture each from my own lab.

| ☐ | File | Capture | Guide |
|---|------|---------|-------|
| ☐ | `T4-01-msf-exploit.png` | Metasploit exploit run + shell obtained | [metasploit](../metasploit/metasploit-guide.md) |
| ☐ | `T4-02-msf-postexploitation.png` | `sysinfo`/`hashdump` output | [metasploit §5](../metasploit/metasploit-guide.md#5-post-exploitation-read-only-on-my-own-vm) |
| ☐ | `T4-03-reverse-shell.png` | Handler catching the reverse-shell connection | [metasploit §4](../metasploit/metasploit-guide.md#4-reverse-shell-via-msfvenom--handler-separate-standard-demonstration) |
| ☐ | `T4-04-hydra-ssh.png` | Hydra success line | [password-attacks](../password-attacks/password-attacks-guide.md) |
| ☐ | `T4-05-john-cracking.png` | `john --show` recovered password | [password-attacks](../password-attacks/password-attacks-guide.md) |
| ☐ | `T4-06-fail2ban-defense.png` (optional) | Banned IP after brute force | [password-attacks §4](../password-attacks/password-attacks-guide.md#4-mitigation-to-demonstratedescribe) |
| ☐ | `T4-07-phishing-checklist.png` | Awareness checklist reviewed/presented | [social-engineering](../social-engineering/phishing-awareness.md) |
| ☐ | `T4-08-static-analysis.png` | EICAR static analysis commands | [malware-basics](../malware-basics/malware-analysis-guide.md) |
| ☐ | `T4-09-dynamic-analysis.png` | ClamAV detecting EICAR | [malware-basics](../malware-basics/malware-analysis-guide.md) |
| ☐ | `T4-10-patches-applied.png` | `apt full-upgrade` before/after | [system-hardening](../system-hardening/hardening-guide.md) |
| ☐ | `T4-11-firewall-hardened.png` | `ufw status` + scan showing closed ports | [system-hardening](../system-hardening/hardening-guide.md) |
| ☐ | `T4-12-services-disabled.png` | Service list before/after | [system-hardening](../system-hardening/hardening-guide.md) |

## Placeholder policy
If something can't be captured, leave the file absent and mark it "not done" in [requirements-matrix.md](../reports/requirements-matrix.md).
