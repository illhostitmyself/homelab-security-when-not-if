# Backups they can't delete

Attackers go after backups. In the Sophos survey quoted in the video, 94% of organizations hit by ransomware said attackers tried to compromise their backups, and 57% of those attempts worked. Backups on the same NAS, writable from the same network, go down with everything else.

**3-2-1**: three copies, on two kinds of storage, one off site. Off site can be rotating USB disks, or a small box at a friend's place on your Tailscale network that accepts encrypted backups it can add to but never delete.

## Append-only target (restic + rest-server)

On the remote box:

```bash
rest-server --path /srv/backups --append-only --private-repos
```

On the machine being backed up:

```bash
export RESTIC_REPOSITORY="rest:http://BACKUP_USER:YOUR_PASSWORD@backup-box.example.ts.net:8000/BACKUP_USER"
export RESTIC_PASSWORD_FILE=/root/restic-password   # never commit this
restic init
restic backup /srv/data
```

Pruning must be done from the remote box, with a credential the machine being backed up doesn't have.

## Test the restore on a schedule

`restore-test.sh` restores a sample to a scratch directory and compares it. A snapshot you've never restored is a hope, not a backup.
