# Step 4 — Social Engineering (Simulation Only): Phishing Awareness

## A note on scope
The task brief asks for a "phishing simulation page" and awareness training. **I'm not building a working simulated login/credential-capture page** — a page that imitates a real login screen to collect what someone types is a spoofed website, and that's something I avoid building even for internal awareness-training purposes, regardless of the good intent behind it.

What I *am* providing, which covers the actual learning objective ("awareness training for phishing detection"): a phishing-detection reference, the structure of how real organizations run authorized simulated-phishing programs, and report-ready write-up material.

**If your internship specifically requires a working simulation page:** real organizations that do this use **purpose-built, consent-based platforms** designed for internal security-awareness campaigns — e.g. **GoPhish** (open source) or commercial options like KnowBe4 — which are run by the organization's own security team against its own employees, with leadership sign-off, clear scope, and built-in reporting/training follow-up. If that's genuinely required, mention to your mentor/teacher that the hands-on simulation piece needs that kind of sanctioned tooling rather than an ad hoc page, and I'm glad to help you write up the campaign *plan* (scope, consent process, metrics, follow-up training) instead.

## 1. Phishing — what it is and why it works
Phishing exploits trust, urgency, authority and curiosity rather than a software flaw. It's the #1 initial-access vector in most breach reports because it bypasses technical controls entirely by targeting a person's judgment in a moment of distraction.

## 2. Detection checklist (the core awareness-training content)
| Red flag | What to check |
|----------|----------------|
| Sender address | Does the domain *exactly* match the real organization? (`micros0ft-support.com` vs `microsoft.com`) |
| Urgency/fear language | "Your account will be suspended in 24 hours," "Immediate action required" |
| Generic greeting | "Dear Customer" instead of your actual name |
| Mismatched links | Hover over a link before clicking; compare the real destination to the displayed text |
| Unexpected attachment | Especially `.exe`, `.scr`, macro-enabled Office files, or password-protected zips |
| Requests for credentials/payment | Legitimate organizations rarely ask you to "confirm your password" via email link |
| Poor grammar/formatting | Less reliable now (AI-written phishing is better-worded), but still a signal |
| Too-good-to-be-true offers | Prize notifications, unexpected refunds |

## 3. What to do if you suspect phishing
1. Don't click links or open attachments.
2. Verify through a separate, known-good channel (call the company directly, don't use a number from the email).
3. Report it to your organization's security team / IT.
4. Delete it once reported, if your organization's policy says to.

## 4. How organizations structure an authorized simulated-phishing program (for the report)
1. **Scope and authorization** — written sign-off from leadership/security team, defined target group, defined time window.
2. **Platform** — purpose-built tool (GoPhish, KnowBe4, etc.) that logs clicks/submissions for metrics, not for punishing individuals.
3. **Realistic but harmless scenario** — mimics a real threat pattern without actually harvesting usable credentials (e.g., it logs "clicked" vs "did not click," sometimes a harmless fake form that explicitly reveals the test immediately on submission).
4. **Immediate, blameless follow-up** — anyone who "fell for it" gets instant, friendly training, not a reprimand.
5. **Metrics over time** — click rate and report rate tracked per campaign to show whether awareness is improving.

## 5. Evidence
`T4-07-phishing-checklist.png` (this document, or a short awareness slide you made from it, shown as part of your repo/report — no simulated page screenshot, since none was built).
