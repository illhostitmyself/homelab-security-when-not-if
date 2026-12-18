# One attack path through a typical homelab

```
exposed port -> vulnerable app -> trusted container -> sideways -> data
   (edge)        (zero-day)        (your media server)  (DB, NAS, nodes)  (copied out or encrypted)
```

| Hop | What the attacker does | Tier | What cuts it |
|---|---|---|---|
| Find a door | Scans for ports you forgot were open, reads certificate logs for your app names | 1 | Count your doors, fail closed, VPN-only admin, wildcard certificate, test with nmap from outside |
| Get in | Uses a vulnerability, a default password or an SSH password login | 1 | SSO with 2FA, SSH keys only, unattended security upgrades, delayed dependency updates |
| Run code in a container | Lands a shell in an app you trust | 2 | Non-root, read-only filesystem, no capabilities, no-new-privileges, no docker.sock |
| Escape to the host | Breaks out of the container | 2 | Put public apps on their own node (a DMZ), keep your NAS credentials elsewhere |
| Move sideways | Reaches databases, other pods, tokens, your NAS | 2 | A database user per app, scoped secrets and service accounts, short-lived tokens, default-deny networking |
| Send data out | Talks to anything it likes | 2 | Egress limited to DNS, the apps it calls and HTTPS |
| Win anyway | Encrypts or deletes your data and your backups | 3 | Alerts, append-only off-site backups, tested restores, a written first-hour plan |

Rough sketch, not a complete threat model.
