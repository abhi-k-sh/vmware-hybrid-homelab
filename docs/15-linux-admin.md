# 15. Linux admin basics (UBU01)

**Goal:** manage the lab Linux server over SSH: files, users, permissions, services, logs and a health check.

## Connect with SSH
Connected from the Windows host over the lab network.

```bash
ssh abhi@ubu01
hostname; whoami; ip a
```

![SSH session](../screenshots/136-linux-ssh.png)

## Files and folders


```bash
pwd
mkdir lab18
cd lab18
echo "My first Linux note" > notes.txt
cat notes.txt
cp notes.txt backup.txt
mv backup.txt old-notes.txt
ls -l
```

![Files](../screenshots/137-linux-files.png)

## Users and groups
The test user has no sudo rights.

```bash
sudo groupadd labteam
sudo adduser student1
sudo usermod -aG labteam student1
id student1
getent group labteam
```

![User and group](../screenshots/138-linux-users.png)

## Team folder permissions
Only the owner and `labteam` can open it. My own account, not in the group, was refused.

```bash
sudo mkdir /srv/labshare
sudo chgrp labteam /srv/labshare
sudo chmod 770 /srv/labshare
sudo -u student1 touch /srv/labshare/hello.txt
```

![Permission test](../screenshots/139-linux-permissions.png)

## Setgid
With `2770`, new files take the folder's group. This sets group ownership only; editing by teammates also needs group write permission.

```bash
sudo chmod 2770 /srv/labshare
sudo -u student1 touch /srv/labshare/team.txt
```

![Setgid result](../screenshots/140-linux-setgid.png)

## Services
SSH shows `disabled` but runs because `ssh.socket` triggers it. I practised stop and start on `cron`, not on SSH.

```bash
systemctl status ssh
sudo systemctl stop cron
sudo systemctl start cron
systemctl is-enabled cron
```

![Services](../screenshots/141-linux-services.png)

## Logs, disk and memory


```bash
sudo journalctl -u ssh -n 10 --no-pager
df -h /
free -h
uptime
```

![Logs and resources](../screenshots/142-linux-logs.png)

## Health check script
[health-check.sh](../Scripts/health-check.sh) reports uptime, disk, memory and two services. It runs only when started by hand.

![Script output](../screenshots/143-linux-healthcheck.png)
