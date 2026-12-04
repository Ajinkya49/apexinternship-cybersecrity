# Step 2 — Project Planning

## 1. Objectives
1. Produce one consolidated, professional penetration-test report covering DVWA/Metasploitable2, synthesizing the real findings from Tasks 2–4.
2. Demonstrate an end-to-end incident-response cycle against a real attack I generated in my own lab (Task 4's Hydra brute force).
3. Package everything as a single capstone deliverable: report, repo, 12-minute video.

## 2. Scope
| In scope | Out of scope |
|----------|---------------|
| Metasploitable2 `192.168.56.20` (incl. DVWA) | Any system I don't own |
| Kali `192.168.56.10` (as both attacker and, for Step 4, the "victim" whose logs are analyzed) | Real production systems, real third parties |
| Findings already produced in Tasks 2 (recon/Nmap/OpenVAS/Wireshark/firewall), 3 (DVWA OWASP Top 10), 4 (Metasploit/password attacks/hardening) | New exploitation beyond what Tasks 2–4 already cover |
| One real incident-response cycle on my own `auth.log` | A SIEM/ELK build-out (not the chosen capstone path) |

## 3. Tools used (all already set up in Tasks 1–4)
Nmap, OpenVAS/Greenbone, Wireshark, Burp Suite, Metasploit, Hydra, John the Ripper, iptables/ufw, fail2ban, plus new for this task: `grep`/`awk` log analysis, and simple shell scripts for the detect/contain/eradicate steps.

## 4. Timeline
| Days | Activity |
|------|----------|
| 49–50 | This plan; confirm which Task 2–4 findings will be reused vs. need a fresh capture |
| 50–55 | Implementation: consolidate findings into one report structure, fill any gaps |
| 55–57 | Run the incident-response simulation |
| 57–59 | Write the final Capstone Report |
| 59–60 | Record the 12-minute video, submit |

## 5. Network diagram
Reused from [Task 1](../../Task-1/lab-setup/network-design.md) — no new machines are introduced for this capstone:
```text
 Host PC (192.168.56.1)
    │
 ═══╪════════ Host-Only network 192.168.56.0/24 ════════
    │                          │
 Kali Linux                Metasploitable2 (+ DVWA)
 192.168.56.10             192.168.56.20
 (attacker AND, for Step 4, the machine whose auth.log I analyze as "defender")
```

## 6. Deliverable mapping
| Brief's deliverable | Where it lives here |
|----------------------|----------------------|
| Capstone Project Report PDF | [reports/Capstone-Report.md](../reports/Capstone-Report.md) → export to PDF for submission |
| GitHub repo with scripts, notes, methodology | this `Task-5/` folder plus the already-pushed Task-1–4 folders |
| 12-min final video | [video/video-script.md](../video/video-script.md) |
| Final submission: report + repo + video link | [reports/submission-checklist.md](../reports/submission-checklist.md) |
