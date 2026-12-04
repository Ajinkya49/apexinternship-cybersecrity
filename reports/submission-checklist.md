# Task 5 (Capstone) Final Submission Checklist

## Reports/docs
- [ ] [Capstone-Report.md](Capstone-Report.md): every `____` filled from real Tasks 1–5 work, exported to PDF
- [ ] [Post-Incident-Report.md](Post-Incident-Report.md): filled from the real IR simulation
- [ ] [Requirements matrix](requirements-matrix.md) updated
- [ ] Tasks 2, 3 and 4's own requirements matrices are also complete (this capstone depends on them)

## Evidence
- [ ] `T5-01` … `T5-05` screenshots (see [checklist](../evidence/EVIDENCE-CHECKLIST.md))
- [ ] Tasks 2–4 evidence folders are complete (referenced, not duplicated, here)

## Video
- [ ] 12-minute final presentation recorded from [video-script.md](../video/video-script.md)
- [ ] Link works logged out; pasted in video script, Capstone Report and root README

## Final submission package (per the brief)
- [ ] Capstone Project Report PDF attached/linked
- [ ] GitHub repo link: `https://github.com/Ajinkya49/apexinternship-cybersecrity`
- [ ] 12-min video link
- [ ] All three submitted together to the teacher/mentor

## Safety and hygiene
- [ ] All IR simulation work used real logs from MY OWN lab attack (Task 4), not fabricated log lines
- [ ] No real customer/production data anywhere
- [ ] `contain-attacker.sh cleanup` run after the demo so the lab firewall isn't left in a blocking state unexpectedly

## Push
```bash
git add .
git status
git commit -m "Task 5: capstone project and incident response simulation"
git push origin main
```
