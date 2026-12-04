# Task 5 — Capstone Project & Incident Response

**Internship:** ApexPlanet Software Pvt. Ltd. — Cybersecurity & Ethical Hacking
**Timeline:** Days 49–60 | **Author:** Ajinkya

## 1. Project selection
**Chosen capstone: Web Application Penetration Test Report (DVWA).**

Rationale: this integrates everything already built across Tasks 1–4 — the lab ([Task 1](../Task-1/README.md)), recon/scanning ([Task 2](../Task-2/README.md)), DVWA exploitation ([Task 3](../Task-3/README.md)), and Metasploit/password-attack work ([Task 4](../Task-4/README.md)) — into one consolidated professional report, rather than standing up new infrastructure (ELK, bWAPP) from scratch. The incident-response simulation (Step 4) is built around a **real attack I already ran**: the Hydra SSH brute force from Task 4, detected in Kali's own `auth.log`.

## 2. Objective
Apply the full skill set from Tasks 1–4 in one consolidated engagement, then simulate detecting and responding to a real incident (not a hypothetical one) using my own log data.

## 3. Ethical use and authorization
> **Everything here targets only systems I own: Metasploitable2/DVWA (`192.168.56.20`) and Kali (`192.168.56.10`), inside my isolated Host-Only lab.**
* This capstone consolidates and extends Tasks 1–4; it introduces no new targets.
* The "incident" simulated in Step 4 is a real event I caused on my own lab VM (the Task 4 Hydra brute force) — not a fabricated log, and not an attack against anyone else.
* No real customer, production, or third-party system is referenced anywhere in this capstone.

## 4. Repository map
```text
Task-5/
├── README.md
├── project-planning/plan.md              Step 2  Objectives, scope, tools, timeline, network diagram
├── implementation/implementation.md      Step 3  Recon→Scanning→Exploitation, consolidated from Tasks 2–4
├── incident-response/ir-simulation.md    Step 4  Detect (auth.log) → Contain → Eradicate → Report
├── scripts/                              detect-bruteforce.sh, contain-attacker.sh, ir-report-helper.sh, validate-repo.sh
├── reports/
│   ├── Capstone-Report.md                the final professional report — fill from MY real work across Tasks 1–5
│   ├── Post-Incident-Report.md           the IR writeup for the Step 4 simulation
│   ├── requirements-matrix.md
│   └── submission-checklist.md
├── evidence/EVIDENCE-CHECKLIST.md
└── video/video-script.md                 12-minute final presentation script
```

## 5. Order of work
| Days | Step | Guide |
|------|------|-------|
| 49–50 | Project planning | [project-planning](project-planning/plan.md) |
| 50–55 | Implementation (consolidate Tasks 2–4 findings) | [implementation](implementation/implementation.md) |
| 55–57 | Incident response simulation | [incident-response](incident-response/ir-simulation.md) |
| 57–59 | Final documentation | [Capstone-Report.md](reports/Capstone-Report.md) |
| 59–60 | Presentation, submission | [video](video/video-script.md), [submission checklist](reports/submission-checklist.md) |

## 6. Expected vs actual
"Expected" blocks are teaching shapes, not my results. My actual results are the real findings already captured in Tasks 2–4's evidence folders, plus whatever is newly captured in `Task-5/evidence/` for the IR simulation. The Capstone Report synthesizes real prior work — it does not repeat exploitation from scratch where Tasks 2–4 already cover it.
