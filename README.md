<<<<<<< HEAD
# Task 4 — Exploitation & System Security

**Internship:** ApexPlanet Software Pvt. Ltd. — Cybersecurity & Ethical Hacking
**Timeline:** Days 37–48 | **Author:** Ajinkya
**Target:** Metasploitable2 `192.168.56.20` only, from Kali `192.168.56.10`, isolated Host-Only network (see [Task 1](../Task-1/lab-setup/network-design.md))

## 1. Objective
Learn the penetration-testing workflow end to end against an intentionally vulnerable training VM: methodology, Metasploit exploitation and post-exploitation, password attacks, phishing-detection awareness, basic malware-analysis concepts, and system hardening.

## 2. Ethical use and authorization
> **All exploitation in this repository targets only Metasploitable2 (`192.168.56.20`), a machine I own and built specifically to be vulnerable, inside my isolated Host-Only lab.**

* Nothing here is run against any system outside `127.0.0.1` / `192.168.56.0/24`.
* Metasploitable2 is deliberately unpatched; exploiting it demonstrates well-documented, 10+ year old, publicly known issues — this is standard pentesting-course material, not novel exploit research.
* **Social engineering is simulation-only, by design, in the literal sense:** this repo does **not** contain a working phishing page or credential-capture mechanism. See [social-engineering/phishing-awareness.md](social-engineering/phishing-awareness.md) for why, and what's documented instead.
* **Malware basics** uses the industry-standard **EICAR test file** only — a harmless string that antivirus engines are designed to flag as a test signature. No real malware is created, downloaded, or analyzed.
* Password attacks (Hydra, John the Ripper) run only against accounts I created in my own lab VMs.
* A tool reporting a result is an observation in a training exercise, not a real-world security assessment.

## 3. Repository map
```text
Task-4/
├── README.md
├── pentest-methodology/methodology.md       Step 1  Recon→Scanning→Exploitation→Post-Exploitation→Reporting
├── metasploit/metasploit-guide.md           Step 2  msfconsole, exploit, reverse shell, post-exploitation
├── password-attacks/password-attacks-guide.md Step 3 Hydra SSH brute force, John the Ripper
├── social-engineering/phishing-awareness.md Step 4  Why no spoof page + phishing-detection training
├── malware-basics/malware-analysis-guide.md Step 5  EICAR static/dynamic analysis in a sandbox
├── system-hardening/hardening-guide.md      Step 6  Patches, firewall, disable unused services
├── scripts/                                 snapshot-reminder.sh, hardening-checklist.sh, validate-repo.sh
├── reports/
│   ├── Penetration-Testing-Report.md        fill from MY real exploitation
│   ├── requirements-matrix.md
│   └── submission-checklist.md
├── evidence/EVIDENCE-CHECKLIST.md
└── video/video-script.md                    10-minute script
```

## 4. Safety-first order of work
1. **Snapshot both VMs before anything in this task.** Metasploit exploitation and password attacks can crash or lock Metasploitable2.
2. Disconnect Kali's NAT adapter before exploitation (keep it for tool installs only).
3. Work through the steps below in order — later steps assume earlier access.

| Days | Step | Guide |
|------|------|-------|
| 37–39 | Methodology | [pentest-methodology](pentest-methodology/methodology.md) |
| 39–41 | Metasploit exploitation | [metasploit](metasploit/metasploit-guide.md) |
| 41–43 | Password attacks | [password-attacks](password-attacks/password-attacks-guide.md) |
| 43–44 | Social engineering (awareness) | [social-engineering](social-engineering/phishing-awareness.md) |
| 44–45 | Malware basics | [malware-basics](malware-basics/malware-analysis-guide.md) |
| 45–47 | System hardening | [system-hardening](system-hardening/hardening-guide.md) |
| 47–48 | Report, evidence, video | [reports](reports/Penetration-Testing-Report.md), [video](video/video-script.md) |

## 5. Expected vs actual
"Expected" blocks are teaching shapes, not my results. My actual results are only what's in `evidence/` and what I fill into the report. No command output in this repo was invented.
=======
# Task 2 — Network Security & Scanning

**Internship:** ApexPlanet Software Pvt. Ltd. — Cybersecurity & Ethical Hacking
**Timeline:** Days 13–24 | **Author:** Ajinkya
**Builds on:** [Task 1 lab](../Task-1/README.md) (Kali `192.168.56.10`, Metasploitable2 `192.168.56.20`, Host-Only `192.168.56.0/24`)

## 1. Objective
Learn reconnaissance, scanning and network-traffic analysis: passive and active recon, Nmap port/service/OS scanning, vulnerability scanning with OpenVAS (Greenbone), packet analysis with Wireshark, and basic firewalling with iptables.

## 2. Ethical use and authorization
> **All testing is restricted to systems I own or explicitly control.**

* Active scanning, packet generation and firewall tests target only `127.0.0.1`, Kali (`192.168.56.10`) and Metasploitable2 (`192.168.56.20`) in the isolated Host-Only lab. Kali's NAT adapter is **disconnected** during them.
* Passive recon uses only domains/assets I own or reserved example domains (e.g. `example.com`). No third-party host found through Shodan or Google dorking is contacted.
* The SYN-flood demonstration is a short, rate-limited burst (capped in the script) against my own VM. No `--flood`, no spoofed sources.
* A scanner finding is an **observation**, not proof of exploitability. This repository does not exploit anything.
* Scripts refuse targets outside the lab range.

## 3. Repository map
```text
Task-2/
├── README.md
├── recon/recon-guide.md                 Step 1  Whois, nslookup, dorking, Shodan, ping sweep, banner grabbing
├── nmap/nmap-guide.md                   Step 2  -sS -sU -sV -O, report creation
├── openvas/openvas-guide.md             Step 3  Greenbone/OpenVAS setup, scan, severity analysis
├── wireshark/packet-analysis-guide.md   Step 4  HTTP/FTP/DNS, FTP credentials, SYN flood
├── firewall/iptables-guide.md           Step 5  allow/deny ports, block a scan
├── scripts/                             nmap-scan.sh, hping3-syn-demo.sh, iptables-demo.sh, validate-repo.sh,
│                                        parse-nmap-xml.py, parse-openvas-csv.py (summarise MY real exports)
├── reports/
│   ├── Nmap-Scan-Report.md              fill from MY real scan output
│   ├── OpenVAS-Vulnerability-Report.md  fill from MY real scan export
│   ├── requirements-matrix.md
│   └── submission-checklist.md
├── evidence/EVIDENCE-CHECKLIST.md       screenshots + logs I must capture
└── video/video-script.md                5-minute demo script
```

## 4. Expected vs actual
Blocks labelled **expected** are teaching examples. **Actual** results are only the files in `evidence/` and `nmap/results-*` / `evidence/terminal-output/` that my scripts wrote on my machines. Fields marked `____` must be filled from real observation. No scan output, screenshot or finding in this repository was fabricated.

## 5. Order of work
| Days | Step | Guide |
|------|------|-------|
| 13–14 | Recon | [recon](recon/recon-guide.md) |
| 15–17 | Nmap + report | [nmap](nmap/nmap-guide.md), [report](reports/Nmap-Scan-Report.md) |
| 18–20 | OpenVAS + report | [openvas](openvas/openvas-guide.md), [report](reports/OpenVAS-Vulnerability-Report.md) |
| 21–22 | Wireshark | [wireshark](wireshark/packet-analysis-guide.md) |
| 23 | iptables | [firewall](firewall/iptables-guide.md) |
| 24 | Evidence, video, submit | [evidence](evidence/EVIDENCE-CHECKLIST.md), [video](video/video-script.md), [checklist](reports/submission-checklist.md) |

## 6. Common pre-flight (every session)
```bash
ip -br addr                 # Kali eth1 = 192.168.56.10 ?
ping -c 2 192.168.56.20     # target up?
```
Snapshot both VMs first (`Machine → Take Snapshot`); scanners can crash old VMs.
=======
# apexinternship-cybersecrity

ApexPlanet Software Pvt. Ltd. — **Cybersecurity & Ethical Hacking Internship**

| Task | Title | Folder | Status |
|------|-------|--------|--------|
| 1 | Foundation & Environment Setup (Days 1–12) | [`Task-1/`](Task-1/README.md) | Documentation drafted — evidence capture in progress |

> **Ethical-use notice:** every activity in this repository is performed only on systems I own or explicitly control (my own Kali Linux VM, Metasploitable2, DVWA, `localhost`) inside an isolated VirtualBox Host-Only network. See [Task-1/README.md](Task-1/README.md#4-ethical-use-and-authorization).db140ad34f312619fa6e72c13f36b285070eff5c
>>>>>>> 0c9b46bad6545eaea4462ea5723d2deba17b309f
