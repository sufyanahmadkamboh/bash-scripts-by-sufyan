# 🛠️ Bash Scripts by Sufyan

Reusable, production-minded Bash utilities for Linux servers and DevOps tasks.  
Each script supports `-h/--help`, sane defaults, exit codes, and simple logging.

## 📦 Install

git clone https://github.com/sufyanahmadkamboh/bash-scripts-by-sufyan.git
cd bash-scripts-by-sufyan
sudo chmod +x bin/*.sh
echo 'export PATH="$PATH:'"$(pwd)"'/bin"' | sudo tee -a /etc/profile.d/sufyan-bins.sh
source /etc/profile

All scripts are POSIX-friendly Bash (tested on Ubuntu). Some actions require sudo.

## 📚 Scripts

| Script                | What it does                    | Quick example                                          |
| --------------------- | ------------------------------- | ------------------------------------------------------ |
| `sys-info.sh`         | Host, OS, CPU, mem, disks, IPs  | `sys-info.sh`                                          |
| `backup-dir.sh`       | Tar+gzip a directory with date  | `backup-dir.sh -s /etc -d /backups`                    |
| `disk-usage.sh`       | Top N disk hogs in a path       | `disk-usage.sh -p /var -n 10`                          |
| `mem-usage.sh`        | Memory summary & top processes  | `mem-usage.sh`                                         |
| `log-trim.sh`         | Trim/rotate logs by size/age    | `log-trim.sh -p /var/log -s 200M -k 7`                 |
| `service-watch.sh`    | Restart & alert if service down | `service-watch.sh -n nginx -r`                         |
| `ssl-expiry-check.sh` | Check TLS expiry for host\:port | `ssl-expiry-check.sh -h example.com -p 443 -w 20 -c 7` |
| `user-create.sh`      | Create user, groups, SSH key    | `user-create.sh -u dev -g sudo -k ~/.ssh/id_rsa.pub`   |
| `firewall-quick.sh`   | UFW quick allow/deny            | `firewall-quick.sh allow 22 80 443`                    |
| `web-ping.sh`         | HTTP health check with retries  | `web-ping.sh -u https://example.com -r 5 -t 3`         |


## 📚 Scripts Collection

# 🔹 System & Info

sys-info.sh
 → Show host, OS, kernel, uptime, CPU, memory, disks, IPs

mem-usage.sh
 → Memory summary & top processes

disk-usage.sh
 → Show top N largest directories/files

# 🔹 Backup & Logs

backup-dir.sh
 → Tar+compress a directory with date stamp

log-trim.sh
 → Rotate/compress logs by size and delete old logs

# 🔹 Monitoring & Services

service-watch.sh
 → Restart service if it stops (systemd)

ssl-expiry-check.sh
 → Check SSL/TLS cert expiry and alert

web-ping.sh
 → Simple HTTP health check with retries

# 🔹 Users & Security

user-create.sh
 → Create user, add groups, install SSH key