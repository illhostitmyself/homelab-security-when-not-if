# Audit checklist

Run this on your own lab. Every item is something the video's audit found or recommends.

## Tier 1: stop the enemy at the gate

- [ ] List every service reachable from the internet. For each: public or internal? Open, closed, or a door with nothing behind it?
- [ ] Default is closed. A new app is private until you open it on purpose.
- [ ] Scan your public IP from outside your network (a phone hotspot works) with `nmap`. Anything unexpected answers? Fix it.
- [ ] UPnP is off on your router.
- [ ] Published Docker ports are bound to `127.0.0.1` or your VPN interface (see `examples/01-docker-port-binding`).
- [ ] Admin services are only reachable over your VPN.
- [ ] VPN policy: no allow-all rule above a narrow one, guests limited, a policy test that fails if a guest reaches SSH or the NAS.
- [ ] Wildcard certificate instead of one public certificate per app.
- [ ] SSO with two-factor in front of everything, and it fails closed.
- [ ] Every app still has its own admin user, in case something reaches it directly.
- [ ] Behind a tunnel or proxy: your login page sees the real client IP, trusted only from the tunnel itself.
- [ ] SSH: keys only, no passwords, listening only on the home network or VPN, limited users.
- [ ] Hardware security keys on GitHub, Cloudflare and your password manager.
- [ ] Unattended security upgrades are on, on every node.
- [ ] Dependency updates wait a few days; security fixes do not auto-merge.
- [ ] Images are pinned to a digest.

## Tier 2: contain a breach

- [ ] Containers run as non-root, read-only, with all capabilities dropped and `no-new-privileges`.
- [ ] Media and data mounts are read-only unless the app must write.
- [ ] Nothing mounts `/var/run/docker.sock`.
- [ ] Kubernetes: Pod Security Admission enforced per namespace; no API token mounted where it isn't needed.
- [ ] Internet-facing apps do not share a machine with your NAS credentials or the cluster's control plane.
- [ ] Smart home devices and guests are on their own VLAN.
- [ ] Every app has its own database user with its own random password.
- [ ] No secrets in config files; full git history scanned with gitleaks or trufflehog.
- [ ] Kubernetes: only the service accounts that need to read secrets can read them.
- [ ] No long-lived token with more power than its job needs; join tokens readable by root only.
- [ ] AI agents get their own weaker identities, and something other than the agent approves deploys.
- [ ] Egress is filtered: DNS, the apps a pod calls, HTTPS.
- [ ] Old collaborators removed from the repos that deploy your lab.

## Tier 3: assume breach

- [ ] Logs are kept long enough to investigate (not hours), and your log store is not full.
- [ ] Kubernetes API audit log and node security logs are collected.
- [ ] Alerts for: reading a secret, a shell in a pod, permission changes, SSH login from somewhere unexpected.
- [ ] A dead man's switch pings an outside service.
- [ ] Backups follow 3-2-1, with one copy off site that you can add to but not delete from.
- [ ] You tested a restore, and test it on a schedule.
- [ ] The first-hour plan is written down where you can reach it when everything is down (`docs/incident-response.md`).
