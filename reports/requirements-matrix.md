# Task 5 Requirements Matrix
✅ = written here. ⏳ = USER ACTION REQUIRED. ➖ = n/a.

| # | Requirement | Documented in | Evidence | Docs | Evidence |
|---|-------------|----------------|----------|------|----------|
| 1.1 | Capstone project selected | [README §1](../README.md#1-project-selection) | — | ✅ | ➖ |
| 2.1 | Objectives, scope, tools, timeline | [project-planning](../project-planning/plan.md) | — | ✅ | ➖ |
| 2.2 | ER/network diagram | [project-planning §5](../project-planning/plan.md#5-network-diagram) | — | ✅ (reuses Task 1) | ➖ |
| 3.1 | Recon, scanning, controlled exploitation | [implementation](../implementation/implementation.md) (consolidates Tasks 2–4) | Tasks 2–4 evidence + `T5-01` | ✅ | ⏳ |
| 3.2 | Document findings with evidence | same | same | ✅ | ⏳ |
| 3.3 | Suggest mitigation strategies | [implementation §5](../implementation/implementation.md#5-mitigation-strategies-consolidated) | — | ✅ | ➖ |
| 4.1 | Detect attack in logs | [ir-simulation §1](../incident-response/ir-simulation.md#1-detect--find-the-attack-in-logs), `detect-bruteforce.sh` | `T5-02` | ✅ | ⏳ |
| 4.2 | Contain & eradicate the simulated threat | [ir-simulation §2–3](../incident-response/ir-simulation.md#2-contain--stop-the-attackers-access), `contain-attacker.sh` | `T5-03`, `T5-04` | ✅ | ⏳ |
| 4.3 | Write Post-Incident Report | [Post-Incident-Report.md](Post-Incident-Report.md) | filled report | ✅ template | ⏳ |
| 5.1 | Professional report (exec summary, methodology, findings, mitigations) | [Capstone-Report.md](Capstone-Report.md) | filled report | ✅ template | ⏳ |
| 5.2 | ER diagrams, screenshots, tool outputs included | Capstone-Report §4, §8 | Tasks 2–5 evidence folders | ✅ structure | ⏳ |
| 6.1 | 12-min final video | [video-script.md](../video/video-script.md) | recorded video + link | ✅ script | ⏳ |
| 6.2 | Hosted report / GitHub link shared | this repository | push + PDF export | ✅ | ⏳ |
| D1 | Capstone Project Report PDF | Capstone-Report.md → export | PDF file | ✅ template | ⏳ export |
| D2 | GitHub repo with scripts, notes, methodology | this repository (Tasks 1–5) | push | ✅ | ⏳ |
| D3 | 12-min final presentation video | video-script.md | recorded | ✅ script | ⏳ |
| D4 | Final submission: report + repo + video link | [submission-checklist.md](submission-checklist.md) | all three | ✅ checklist | ⏳ |

## What has been verified
| Item | Status |
|------|--------|
| File presence, fences, links, script syntax | `scripts/validate-repo.sh` |
| `detect-bruteforce.sh`, `ir-report-helper.sh` | Smoke-tested against synthetic `auth.log` data in a sandbox (not real lab data); output matched expected brute-force pattern |
| `contain-attacker.sh` | Syntax-checked; IP-format guard tested; not run against real iptables (unavailable in this sandbox) |
| All Tasks 2–4 findings referenced here | Only as valid as those tasks' own evidence — this report is a synthesis, not independent proof |
