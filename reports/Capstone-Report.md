# Capstone Project Report — Web Application Penetration Test (DVWA/Metasploitable2)

**Author:** Ajinkya **Date:** `____`
**Internship:** ApexPlanet Software Pvt. Ltd. — Cybersecurity & Ethical Hacking

## 1. Executive summary
`____` (2–4 sentences: overall engagement, what was tested, headline findings, overall risk posture, key recommendations)

## 2. Scope and authorization
Target: Metasploitable2/DVWA (`192.168.56.20`), tested from Kali (`192.168.56.10`), isolated Host-Only lab I own. Self-authorized training engagement as part of the ApexPlanet internship. No real/production/third-party system involved.

## 3. Methodology
Followed throughout Tasks 2–4 and consolidated here: Reconnaissance → Scanning → Exploitation → Post-Exploitation → Reporting (see [Task 4 methodology](../../Task-4/pentest-methodology/methodology.md)).

## 4. Findings (consolidated from Tasks 2–4)
| # | Finding | Category | Source task | Severity | Status |
|---|---------|----------|-------------|----------|--------|
| 1 | vsftpd 2.3.4 backdoor → root shell | Exploitation | Task 4 | Critical | `____` |
| 2 | SQL Injection (DVWA) | Web App (OWASP) | Task 3 | `____` | `____` |
| 3 | Stored/Reflected XSS (DVWA) | Web App (OWASP) | Task 3 | `____` | `____` |
| 4 | CSRF (DVWA password change) | Web App (OWASP) | Task 3 | `____` | `____` |
| 5 | LFI / RFI (DVWA) | Web App (OWASP) | Task 3 | `____` | `____` |
| 6 | Weak SSH credentials (Hydra) | Credential | Task 4 | `____` | `____` |
| 7 | OpenVAS findings (see Task 2 report for full list) | Vulnerability scan | Task 2 | `____` | `____` |
| 8 | Missing security headers | Configuration | Task 3 | `____` | `____` |

(Pull exact severities/status from the real, filled Task 2/3/4 reports — don't invent numbers here.)

## 5. Risk summary
`____` (overall risk rating and rationale, tying findings together — e.g. the Metasploit root shell is the single highest-impact finding because it bypasses every web-layer control)

## 6. Mitigation roadmap
| Priority | Fix | Addresses |
|----------|-----|-----------|
| 1 | Patch/remove vsftpd 2.3.4 | Finding 1 |
| 2 | Prepared statements, output encoding, CSRF tokens, path allow-lists | Findings 2–5 |
| 3 | Strong unique passwords + account lockout/fail2ban + SSH keys | Finding 6 |
| 4 | Address OpenVAS findings by severity | Finding 7 |
| 5 | Add security headers | Finding 8 |

## 7. Incident response capability demonstrated
See [Post-Incident-Report.md](Post-Incident-Report.md) — a real detect→contain→eradicate→recover cycle was run against the Task 4 Hydra attack using Kali/Metasploitable2's own logs.

## 8. Evidence index
All screenshots referenced above live in their originating task's `evidence/` folder (`Task-2/evidence/`, `Task-3/evidence/`, `Task-4/evidence/`), plus `Task-5/evidence/` for the IR simulation (`T5-01`–`T5-04`).

## 9. Limitations
Metasploitable2/DVWA are intentionally vulnerable training systems; findings here demonstrate well-known, long-documented issues in a classroom context, not a real-world client assessment. No destructive actions or persistence were used anywhere in Tasks 1–5.

## 10. Conclusion
`____`

## 11. Ethical-use declaration
All work across this capstone targeted only systems I own in my isolated lab. Signed: `____`
