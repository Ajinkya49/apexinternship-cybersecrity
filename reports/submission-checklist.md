# Task 4 Final Submission Checklist
Tick only when true on GitHub. Run `scripts/validate-repo.sh` first.

## Reports/docs
- [ ] [Penetration-Testing-Report.md](Penetration-Testing-Report.md): every `____` filled from real exploitation
- [ ] All six guides present and checked against my actual tool versions/output
- [ ] [Requirements matrix](requirements-matrix.md) updated
- [ ] Ethical-use statement present (README §2, report §13)
- [ ] Noted clearly that no working phishing page exists, and why

## Evidence
- [ ] `T4-01` … `T4-12` screenshots (see [checklist](../evidence/EVIDENCE-CHECKLIST.md))
- [ ] No screenshot edited, downloaded or generated
- [ ] `hashdump` output not pasted verbatim into the public report if it looks sensitive — summarized instead

## Video
- [ ] 10-minute demo recorded, showing at least one exploit **with explanation of what happened and why**
- [ ] Link works logged out; pasted in video script, report and root README

## Safety and hygiene
- [ ] All exploitation targeted only `192.168.56.20` from `192.168.56.10`
- [ ] VM snapshots taken before exploitation/password attacks, restored after
- [ ] No payload files (`revshell.elf`, etc.) committed to the repo
- [ ] No real password hashes/credentials from outside the lab anywhere in the repo
- [ ] EICAR file is the only "malware" sample anywhere in the repo

## Push
```bash
git add .
git status
git commit -m "Task 4: exploitation and system security - pentest, hardening, and evidence"
git push origin main
```
