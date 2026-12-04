# Step 6 — System Hardening

Applying this to **Kali** is safer and more realistic than hardening Metasploitable2 (which is deliberately left vulnerable as a permanent target for Tasks 2–4). Note in the report that you understand Metasploitable2's hardening would be "don't run this in production, ever" — its value is purely as a static training target.

## 1. Apply security patches
```bash
sudo apt update
apt list --upgradable
sudo apt full-upgrade -y
sudo apt autoremove -y
```
Record before/after: how many packages were upgradable, any that needed a reboot (`[ -f /var/run/reboot-required ] && echo "reboot needed"`).

## 2. Configure the firewall to block unwanted traffic
Reuse the iptables concepts from [Task 2](../../Task-2/firewall/iptables-guide.md), or use `ufw` for a simpler default-deny baseline:
```bash
sudo apt install ufw -y
sudo ufw default deny incoming
sudo ufw default allow outgoing
sudo ufw allow ssh                 # keep my own access
sudo ufw enable
sudo ufw status verbose
```
*Expected:* `ufw status verbose` shows a default-deny incoming policy with SSH explicitly allowed — demonstrate a scan (`nmap 192.168.56.10`) showing other ports now closed/filtered compared to before.

## 3. Disable unused services
```bash
systemctl list-units --type=service --state=running   # see what's actually running
sudo systemctl disable --now <service-name>            # for anything not needed (e.g. an unused print spooler, avahi if unused)
systemctl list-unit-files --state=enabled               # confirm it no longer starts at boot
```
Pick 2–3 genuinely unused services on your Kali VM, record what they were and why they're unnecessary, and disable them. Never disable `ssh`, `networking`, or anything you need for the lab itself.

## 4. Additional hardening checklist (document which you applied)
| Control | Command / check |
|---------|------------------|
| Disable root SSH login | `PermitRootLogin no` in `/etc/ssh/sshd_config`, then `sudo systemctl restart ssh` |
| Disable password SSH auth (keys only) | `PasswordAuthentication no` (only after confirming key-based login works!) |
| Automatic security updates | `sudo apt install unattended-upgrades -y` |
| Minimal installed packages | `dpkg -l \| wc -l` before/after removing anything unused |
| File integrity baseline | `sudo apt install aide -y && sudo aideinit` (optional, for awareness) |

## 5. Why this matters (ties back to Steps 2–3)
* Patches would have **prevented the vsftpd backdoor exploit** in Step 2 — that vulnerability was fixed in later vsftpd versions years ago.
* The firewall would have **blocked the reverse-shell handler's inbound listener** had it been Kali being attacked instead of attacking.
* Disabling unused services and SSH hardening would have **prevented the Hydra brute force** in Step 3 from having a path in at all.

## 6. Evidence
`T4-10-patches-applied.png` (`apt full-upgrade` before/after), `T4-11-firewall-hardened.png` (`ufw status` + a scan showing closed ports), `T4-12-services-disabled.png` (`systemctl` before/after disabling a service).
