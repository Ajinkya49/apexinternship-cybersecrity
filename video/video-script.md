# Task 4 — 10-Minute Video Script

**Video link:** `PASTE-VIDEO-LINK-HERE`
**Goal:** demonstrate one exploit end-to-end **with explanation**, plus the hardening fix.

## Before recording
VM snapshots fresh, Metasploit exploit tested beforehand (don't debug live), hashes/wordlists ready, ufw/fail2ban demo prepped if doing it.

## Timeline
| Time | Section | Show | Say | Evidence |
|------|---------|------|-----|----------|
| 0:00–0:40 | Intro | README, lab diagram | "I'm Ajinkya. ApexPlanet Task 4: Exploitation & System Security, against Metasploitable2 in my own isolated lab." | README |
| 0:40–1:30 | Methodology | methodology.md | "I followed recon, scanning, exploitation, post-exploitation, reporting — reusing my Task 2 scan results to pick this target." | methodology |
| 1:30–3:30 | Exploitation | msfconsole running `vsftpd_234_backdoor`, shell obtained | "Metasploitable2 ships a deliberately backdoored FTP service from 2011. This module connects and gives me a root shell directly — an extreme but realistic example of what an unpatched, known-vulnerable service costs you." | `T4-01` |
| 3:30–4:30 | Post-exploitation | `sysinfo`, `hashdump` | "From here I confirm what I've gained — sysinfo, and the password hashes, which I'll crack next." | `T4-02` |
| 4:30–5:15 | Reverse shell | handler catching connection | "This shows the more general reverse-shell pattern most real exploits use — the target connects out to me, which often slips past inbound firewall rules." | `T4-03` |
| 5:15–6:30 | Password attacks | Hydra success, John cracking | "Hydra finds the weak default msfadmin account over SSH; John then cracks the dumped hashes offline using a wordlist." | `T4-04`, `T4-05` |
| 6:30–7:15 | Phishing awareness | checklist doc | "For social engineering, I focused on the detection side — the red flags that actually stop phishing, rather than building a working fake login page." | `T4-07` |
| 7:15–8:00 | Malware basics | EICAR static + ClamAV | "Using the industry-standard EICAR test file, I compare static analysis — just inspecting the file — against dynamic analysis, where ClamAV actually flags it running." | `T4-08`, `T4-09` |
| 8:00–9:30 | Hardening | patches, ufw, disabled services | "Patching this exact vsftpd version would have stopped the whole exploit chain. Here's the firewall locked down and two unused services disabled on Kali." | `T4-10`–`T4-12` |
| 9:30–10:00 | Wrap-up | GitHub repo | "Full report, scripts and evidence are in my repo. Thanks for watching." | repo |

## After recording
- [ ] About 10 minutes, one full exploit **explained**, plus the fix shown
- [ ] Only my own lab visible, no real credentials
- [ ] Link recorded in the repo
