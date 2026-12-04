<<<<<<< HEAD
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
=======
<<<<<<< HEAD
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
=======
# Task 2 Evidence Checklist

**Rule: never fabricate evidence.** All screenshots/logs must come from my own lab. This folder currently contains **no screenshots** — every item below is **USER ACTION REQUIRED**. Save PNGs in `Task-2/evidence/` with the exact names below. Make sure the VM window, IPs and time are visible; blur anything personal (e.g. real domain owner details, Shodan IPs).

| ☐ | File | What to capture | Guide |
|---|------|-----------------|-------|
| ☐ | `T2-01-recon-passive.png` | `whois` and `nslookup`/`dig` output for an owned/reserved domain; Shodan + dork syntax screenshots (identifiers blurred) | [recon](../recon/recon-guide.md) |
| ☐ | `T2-02-recon-active.png` | `nmap -sn 192.168.56.0/24` and a banner grab (`nc`/`curl -I`) | [recon](../recon/recon-guide.md#2-active-recon-lab-only) |
| ☐ | `T2-03-nmap-tcp.png` | `nmap -sS -p- 192.168.56.20` with output | [nmap](../nmap/nmap-guide.md) |
| ☐ | `T2-04-nmap-udp.png` | `nmap -sU --top-ports 30 …` with output | [nmap](../nmap/nmap-guide.md) |
| ☐ | `T2-05-nmap-version-os.png` | `-sV` and `-O` results | [nmap](../nmap/nmap-guide.md) |
| ☐ | `T2-06-openvas-dashboard.png` | Greenbone task `Done`, target `192.168.56.20` visible | [openvas](../openvas/openvas-guide.md) |
| ☐ | `T2-07-openvas-results.png` | Results list sorted by severity | [openvas](../openvas/openvas-guide.md) |
| ☐ | `T2-08-wireshark-http-dns.png` | Wireshark with `http` and/or `dns` filter showing lab traffic | [wireshark](../wireshark/packet-analysis-guide.md) |
| ☐ | `T2-09-wireshark-ftp-credentials.png` | FTP `USER`/`PASS` of the **lab account** in clear text (filter visible) | [wireshark §4.3](../wireshark/packet-analysis-guide.md#43-ftp-traffic-and-clear-text-credentials) |
| ☐ | `T2-10-wireshark-syn-flood.png` | SYN filter + Conversations or I/O graph showing the burst | [wireshark §4.4](../wireshark/packet-analysis-guide.md#44-syn-flood-analysis-simulated-with-hping3) |
| ☐ | `T2-11-iptables-baseline.png` | Baseline rules + scan showing port 8080 open | [firewall](../firewall/iptables-guide.md) |
| ☐ | `T2-12-iptables-blocked.png` | `LABDEMO` rule + rescan showing 8080 `filtered` | [firewall](../firewall/iptables-guide.md) |
| ☐ | `T2-13-iptables-scan-blocked.png` | Scan-defense rules + `LAB-PORTSCAN` log lines | [firewall](../firewall/iptables-guide.md) |

## Files and logs I must produce myself
| ☐ | Item | Created by |
|---|------|-----------|
| ☐ | `nmap/results-<timestamp>/` (`.nmap`, `.xml`, `.gnmap`, `.html`) | `sudo scripts/nmap-scan.sh` |
| ☐ | `openvas/<exported-report>.pdf` | Greenbone web UI |
| ☐ | `evidence/terminal-output/hping3-syn-demo-*.txt` | `scripts/hping3-syn-demo.sh` |
| ☐ | Wireshark captures (kept locally, not committed) | Wireshark |
| ☐ | Video link in [video-script.md](../video/video-script.md) | Upload after recording |

## Placeholder policy
If I cannot capture something, I leave the file **absent** and mark it *not done* in the [requirements matrix](../reports/requirements-matrix.md). I do not use edited, downloaded or generated images.
>>>>>>> 0c9b46bad6545eaea4462ea5723d2deba17b309f
>>>>>>> ba31a872e1368d31fe845890f31d021fd0ef2f01
