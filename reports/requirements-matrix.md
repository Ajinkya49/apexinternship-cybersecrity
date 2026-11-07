# Task 4 Requirements Matrix
✅ = written here. ⏳ = USER ACTION REQUIRED (no evidence yet). ➖ = n/a. ✗ = intentionally not built (see note).

| # | Requirement | Documented in | Evidence | Docs | Evidence |
|---|-------------|----------------|----------|------|----------|
| 1.1 | Pentest methodology phases documented | [methodology](../pentest-methodology/methodology.md) | — | ✅ | ➖ |
| 1.2 | Document every step in detail | all guides + report | filled report | ✅ templates | ⏳ |
| 2.1 | Exploit a known Metasploitable2 vulnerability | [metasploit guide](../metasploit/metasploit-guide.md) | `T4-01` | ✅ | ⏳ |
| 2.2 | Reverse shell for system access | [metasploit §4](../metasploit/metasploit-guide.md#4-reverse-shell-via-msfvenom--handler-separate-standard-demonstration) | `T4-03` | ✅ | ⏳ |
| 2.3 | Post-exploitation: sysinfo, hashdump | [metasploit §5](../metasploit/metasploit-guide.md#5-post-exploitation-read-only-on-my-own-vm) | `T4-02` | ✅ | ⏳ |
| 3.1 | Brute-force SSH with Hydra | [password-attacks](../password-attacks/password-attacks-guide.md) | `T4-04` | ✅ | ⏳ |
| 3.2 | Crack hashed passwords with John the Ripper | [password-attacks](../password-attacks/password-attacks-guide.md) | `T4-05` | ✅ | ⏳ |
| 4.1 | Phishing simulation page | [social-engineering](../social-engineering/phishing-awareness.md) | — | ✗ not built — spoofed/credential-capturing pages aren't something I build, even for internal training; see the doc for why and the alternative | ➖ |
| 4.2 | Awareness training for phishing detection | [social-engineering](../social-engineering/phishing-awareness.md) | `T4-07` | ✅ | ⏳ |
| 5.1 | Study malware (static vs dynamic analysis) | [malware-basics](../malware-basics/malware-analysis-guide.md) | `T4-08` | ✅ | ⏳ |
| 5.2 | Analyze a benign sample in a sandbox | [malware-basics](../malware-basics/malware-analysis-guide.md) (EICAR only) | `T4-09` | ✅ | ⏳ |
| 6.1 | Apply security patches | [system-hardening](../system-hardening/hardening-guide.md) | `T4-10` | ✅ | ⏳ |
| 6.2 | Configure firewall to block malicious traffic | [system-hardening](../system-hardening/hardening-guide.md) | `T4-11` | ✅ | ⏳ |
| 6.3 | Disable unused services | [system-hardening](../system-hardening/hardening-guide.md) | `T4-12` | ✅ | ⏳ |
| D1 | Penetration Testing Report with screenshots | [Penetration-Testing-Report.md](Penetration-Testing-Report.md) | filled report | ✅ template | ⏳ |
| D2 | GitHub repo documenting exploitation + mitigations | this repository | push | ✅ | ⏳ |
| D3 | 10-min demo video of an exploit with explanation | [video-script.md](../video/video-script.md) | recorded video + link | ✅ script | ⏳ |
| — | Ethical-use statement | [README §2](../README.md#2-ethical-use-and-authorization) | — | ✅ | ➖ |

## What has been verified
| Item | Status |
|------|--------|
| File presence, fences, links, script syntax | `scripts/validate-repo.sh` |
| EICAR test string | Byte-verified (68 bytes) and SHA-256 matches the value published by eicar.org |
| `snapshot-reminder.sh`, `hardening-checklist.sh` | Syntax-checked |
| Metasploit, Hydra, John, ClamAV, ufw, fail2ban, actual exploitation | **Not executed** — no Metasploit/Metasploitable2/Kali tooling available to the author of these docs. Must be run and confirmed on my own lab |
| Phishing simulation page | **Not built at all**, by design — not a gap to fill, a scope decision |
