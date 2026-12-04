# Task 5 — 12-Minute Final Presentation Script

**Video link:** `PASTE-VIDEO-LINK-HERE`
**Goal:** present the whole capstone as one coherent story — plan, findings across Tasks 2–4, then a live incident-response cycle.

## Before recording
Have the filled Capstone Report, Post-Incident Report, and key screenshots from Tasks 2–4 ready to show; IR scripts tested beforehand.

## Timeline
| Time | Section | Show | Say | Reference |
|------|---------|------|-----|-----------|
| 0:00–0:45 | Intro | README, lab diagram | "I'm Ajinkya. This is my ApexPlanet capstone: a consolidated web-app penetration test of DVWA/Metasploitable2, plus a real incident-response simulation, all in my own isolated lab." | README |
| 0:45–1:45 | Project plan | project-planning/plan.md | "I chose the pentest-report path since it builds directly on everything from Tasks 1 through 4 rather than standing up new infrastructure." | plan.md |
| 1:45–3:30 | Recon & scanning recap | Task 2 Nmap/OpenVAS evidence | "Scanning found these open services and OpenVAS flagged ___ findings by severity." | Task-2 evidence |
| 3:30–5:30 | Web app findings recap | Task 3 SQLi/XSS/CSRF/LFI evidence | "Against DVWA I demonstrated SQL injection, stored and reflected XSS, CSRF, and file inclusion — each with its fix shown at High security." | Task-3 evidence |
| 5:30–7:00 | Exploitation recap | Task 4 Metasploit/Hydra evidence | "The vsftpd backdoor gave a direct root shell; Hydra then found a weak SSH credential, which sets up the incident I respond to next." | Task-4 evidence |
| 7:00–9:30 | Incident response (live) | detect → contain → eradicate → recover | "Here I'm the defender: detecting that same Hydra attack in the real auth.log, blocking the source IP, rotating the compromised password, and confirming recovery." | `T5-02`–`T5-05` |
| 9:30–11:00 | Mitigation roadmap | Capstone Report §6 | "Pulling it all together: patch the backdoor service first, fix the web-app input-handling issues, enforce strong credentials with lockout, and add header/config hardening." | Capstone-Report |
| 11:00–11:45 | Lessons learned | Post-Incident-Report §8 | "The biggest gap was detection speed — nothing was watching logs in real time. Prevention (patching, MFA, key-based SSH) beats reacting after the fact." | Post-Incident-Report |
| 11:45–12:00 | Wrap-up | GitHub repo | "Full report, repo and this video are my final submission. Thank you." | repo |

## After recording
- [ ] About 12 minutes, tells one coherent story end-to-end
- [ ] Only my own lab visible throughout
- [ ] Link recorded in the repo and submitted alongside the report and repo link
