<<<<<<< HEAD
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
=======
# Task 2 Final Submission Checklist
Tick a box only when it is true on GitHub. Run `scripts/validate-repo.sh` first.

## Reports and docs
- [ ] [Nmap-Scan-Report.md](Nmap-Scan-Report.md): every `____` filled from my real scan files
- [ ] [OpenVAS-Vulnerability-Report.md](OpenVAS-Vulnerability-Report.md): filled from my real export; PDF saved in `openvas/`
- [ ] Guides present: recon, nmap, openvas, wireshark, firewall
- [ ] [Requirements matrix](requirements-matrix.md): every ⏳ turned into ✅ or honestly marked not done
- [ ] Ethical-use statement present (README §2, both reports)

## Evidence (my own lab)
- [ ] `T2-01` … `T2-13` screenshots (see [checklist](../evidence/EVIDENCE-CHECKLIST.md))
- [ ] `nmap/results-<timestamp>/` committed
- [ ] `evidence/terminal-output/hping3-syn-demo-*.txt` committed
- [ ] No screenshot is edited, downloaded or generated

## Video
- [ ] 5-minute demo recorded from [video-script.md](../video/video-script.md), showing a scan and findings
- [ ] Link works logged out; pasted in the video script, root README and reports

## Safety and hygiene
- [ ] All active tests targeted only `127.0.0.1` / `192.168.56.x`, with Kali NAT disconnected
- [ ] SYN burst was capped, no `--flood`, no spoofed sources
- [ ] iptables demo cleaned up (`iptables-demo.sh cleanup`)
- [ ] No passwords (e.g. Greenbone admin password), `.pcap/.pcapng`, keys or real personal data committed
- [ ] Shodan/dork screenshots contain no third-party IPs or private data
>>>>>>> 0c9b46bad6545eaea4462ea5723d2deba17b309f

## Push
```bash
git add .
git status
<<<<<<< HEAD
git commit -m "Task 4: exploitation and system security - pentest, hardening, and evidence"
=======
git commit -m "Task 2: network security and scanning - reports, scripts and evidence"
>>>>>>> 0c9b46bad6545eaea4462ea5723d2deba17b309f
git push origin main
```
