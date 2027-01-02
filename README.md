1. Aliza Ahmed, 2312356 - BSCS 7G, 356

2. Scripts:

Setup.sh: Takes N as an argument and prints a usage error and exits if missing.
It creates the two team groups: sales356 and hr356, and four users ali356, sara356,
 omar356, zara356) with home folders, creates /srv/sales356 and /srv/hr356 with 
2770 (setgid) permissions so only each team has full access and new files inherit the 
team group, it also creates /srv/backups with root only permissions -> 700, and is safe
 to run multiple times.
Command to run: "sudo ./setup.sh 356"

Backup.sh: It takes a team folder name as an argument, validates that an argument was 
provided and that /srv/team exists, and creates a dated .tar.gz compressed archive 
inside /srv/backups/team_YYYY-MM-DD.tar.gz, printing where the backup was saved.
Command to run: "sudo ./backup.sh sales356" and "sudo ./backup.sh hr356"

3. Cron:

30 2 * * * /home/aliza/csc4726-final-2312356/backup.sh sales356
30 2 * * * /home/aliza/csc4726-final-2312356/backup.sh hr356

30 2 * * * means that at 2:30 AM every single day, it will backup into both the team 
folders. 

4. On a real office server, instead of storing backups only on /srv/backups (local disk),
I would rather use the 3-2-1 rule that means keeping 3 copies of data on 2 different 
media types, with 1 encrypted copy stored offsite like cloud storage. Another thing I 
would set up would be automatic backup rotation that would delete backups after a 
certain time period so that the disk does not fill up.
