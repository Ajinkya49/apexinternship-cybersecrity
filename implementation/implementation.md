# Step 3 — Implementation

This consolidates real work already documented in Tasks 2–4, rather than repeating it. For each phase, I point to the source guide/report and pull the finding into one table here.

## 1. Reconnaissance (from Task 2)
Source: [Task 2 recon](../../Task-2/recon/recon-guide.md), filled results in [Task 2's report](../../Task-2/reports/Nmap-Scan-Report.md).
Summary to fill from my real Task 2 work: `____` (live hosts found, banners grabbed)

## 2. Scanning (from Task 2)
Source: [Task 2 Nmap guide](../../Task-2/nmap/nmap-guide.md) and [Nmap-Scan-Report.md](../../Task-2/reports/Nmap-Scan-Report.md); [OpenVAS guide](../../Task-2/openvas/openvas-guide.md) and [OpenVAS-Vulnerability-Report.md](../../Task-2/reports/OpenVAS-Vulnerability-Report.md).
Pull into this capstone: open ports/services found, OpenVAS severity counts — copy the real numbers from those reports once filled: `____`

## 3. Exploitation (from Tasks 3 and 4)
| Source | Vulnerability class | Result (fill from the real Task 3/4 reports) |
|--------|----------------------|------------------------------------------------|
| [Task 3 SQLi](../../Task-3/sqli/sqli-guide.md) | SQL Injection | `____` |
| [Task 3 XSS](../../Task-3/xss/xss-guide.md) | Stored/Reflected XSS | `____` |
| [Task 3 CSRF](../../Task-3/csrf/csrf-guide.md) | CSRF | `____` |
| [Task 3 File Inclusion](../../Task-3/file-inclusion/lfi-rfi-guide.md) | LFI/RFI | `____` |
| [Task 4 Metasploit](../../Task-4/metasploit/metasploit-guide.md) | vsftpd backdoor → root shell | `____` |
| [Task 4 Password Attacks](../../Task-4/password-attacks/password-attacks-guide.md) | Weak SSH credentials | `____` |

## 4. Documented findings with evidence
Every row above has its own evidence already required in Tasks 2–4's evidence checklists; this capstone does not duplicate those screenshots, it references them by filename in the [Capstone Report](../reports/Capstone-Report.md).

## 5. Mitigation strategies (consolidated)
| Root cause (seen across multiple findings) | Fix |
|------|-----|
| Outdated/unpatched software (vsftpd 2.3.4, DVWA itself) | Patch management, retire end-of-life software |
| Unvalidated input reaching SQL/HTML/file-path contexts | Prepared statements, output encoding, path allow-lists |
| Weak/default credentials | Strong unique passwords, account lockout, MFA |
| Missing security headers | CSP, X-Frame-Options, nosniff, etc. ([Task 3](../../Task-3/security-headers/headers-guide.md)) |
| No rate limiting on auth endpoints | fail2ban / app-level lockout ([Task 4](../../Task-4/password-attacks/password-attacks-guide.md#4-mitigation-to-demonstratedescribe)) |

## 6. Evidence
This step produces no new screenshots of its own — it's a synthesis. Evidence: `T5-01-implementation-summary.png` (a screenshot of this filled-in document, or of the consolidated findings table in the final report).
