# Step 4 — Incident Response Simulation

**This is not a hypothetical scenario.** The "incident" is the **real Hydra SSH brute-force attack I ran in [Task 4](../../Task-4/password-attacks/password-attacks-guide.md#1-brute-force-ssh-with-hydra)** against Metasploitable2 `192.168.56.20`. Kali's own logs (if I brute-forced Kali itself for the fail2ban demo) or Metasploitable2's `/var/log/auth.log` recorded that attack. I now play the "defender" role: analyze those real logs, detect the attack pattern, contain it, and write a real post-incident report — closing the loop between red-team (Task 4) and blue-team (this task).

## 1. Detect — find the attack in logs
On whichever machine was Hydra's **target** (Metasploitable2 `192.168.56.20`, or Kali `127.0.0.1` if that's what you brute-forced for the fail2ban demo):
```bash
grep -i 'sshd' /var/log/auth.log | tail -n 100          # raw SSH-related log lines
grep -i 'Failed password' /var/log/auth.log              # every failed login attempt
grep -i 'Accepted password' /var/log/auth.log            # successful logins (the one Hydra found)
```
Or use the detection helper, which flags any source IP with an unusually high number of failed attempts in a short window (a basic brute-force signature):
```bash
cd Task-5/scripts
./detect-bruteforce.sh /var/log/auth.log
```
*Expected:* many `Failed password for <user> from <attacker-ip> port <n> ssh2` lines in quick succession from the same source IP, followed by one `Accepted password` line — this is exactly what Hydra's behavior looks like in `auth.log`, since it tries one credential pair per connection.

## 2. Contain — stop the attacker's access
Once the source IP is identified from the log analysis above:
```bash
cd Task-5/scripts
sudo ./contain-attacker.sh <attacker-ip>      # adds a DROP rule for that IP only
```
This reuses the same iptables approach from [Task 2](../../Task-2/firewall/iptables-guide.md) and [Task 4's fail2ban](../../Task-4/password-attacks/password-attacks-guide.md#fail2ban-demo-optional-on-kali-as-a-stand-in-server-to-show-the-defense-not-on-metasploitable2) demo, but targeted and minimal: block exactly the IP found in the logs, nothing broader.

## 3. Eradicate — remove any resulting foothold
Since the Hydra attack succeeded against the `msfadmin` account:
1. **Change the compromised account's password immediately**: `sudo passwd msfadmin` (use a strong, unique one for the rest of the lab, or disable the account if it's not needed: `sudo usermod -L msfadmin`).
2. **Check for anything left behind** by the access gained via Task 4 (new SSH keys in `~/.ssh/authorized_keys`, unexpected cron jobs, unexpected running processes, the `revshell.elf` payload file if it's still on disk from Task 4):
```bash
cat ~msfadmin/.ssh/authorized_keys 2>/dev/null
crontab -u msfadmin -l 2>/dev/null
ps aux | grep -v grep | grep -iE 'revshell|nc -l|/tmp/'
find / -name 'revshell.elf' 2>/dev/null
```
3. **Restore the VM snapshot** if anything looks like a genuine persistent foothold rather than something you intentionally left from Task 4's testing.

## 4. Recover
Confirm the service is healthy and the fix holds:
```bash
sudo systemctl status ssh
ssh msfadmin@192.168.56.20          # should now require the NEW password
```
Re-run a scaled-down Hydra attempt with the **old** password list — it should now fail across the board, confirming the credential was actually rotated.

## 5. Lessons learned (feed into the post-incident report)
* **Detection gap:** nothing was watching `auth.log` in real time during Task 4 — I only noticed because I caused the attack myself. A real environment needs active monitoring (log alerting, fail2ban, a SIEM) rather than after-the-fact review.
* **Containment speed:** blocking by IP is fast but trivially bypassed by an attacker who changes source address; it buys time, it isn't the fix.
* **Root cause:** the actual fix is what Task 4's hardening step already covers — disable password auth / use SSH keys, add fail2ban, use strong unique passwords — containment and eradication are reactive, prevention is what actually closes this class of incident.

## 6. Evidence
`T5-02-ir-detection.png` (`detect-bruteforce.sh` output or raw `grep` showing the attack pattern), `T5-03-ir-containment.png` (`contain-attacker.sh` applied + confirmation the IP is now blocked), `T5-04-ir-eradication.png` (password changed, no leftover foothold found).
