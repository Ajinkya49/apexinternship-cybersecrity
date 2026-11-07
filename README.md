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
