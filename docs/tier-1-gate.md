# Tier 1: stop the enemy at the gate

Goal: as few ways in as possible, none of them by accident.
Examples: `01`, `02`, `03`, `04`. Checklist: [`audit-checklist.md`](audit-checklist.md).

## 1. Count your doors

Make a list. For each service:

| Service | Reachable from | Auth | Door or just a frame? |
|---|---|---|---|
| (fill in) | internet / LAN / VPN only | SSO+2FA / own login / none | does something actually block the path? |

Sources for the list: your router's port forwards, your tunnel's public hostnames, your reverse proxy's routes, your DNS zone, and `ss -tlnp` on every host.

**Fail closed.** Public-by-default designs (an app is public unless you remember to mark it private) fail silently: one missing flag exposes an app and nobody notices for days. Flip it: private unless explicitly opened. Keep a short list of the doors that can't be private (a media server that must be reachable by friends' TVs, a request page), and make that list the only thing in your public config.

A design that exposes by default can also be undone by something mundane. In the example audit, a stale browser tab with an admin UI silently flipped an app's auth back to off, twice. Settings that can be changed from a UI and aren't enforced by code will drift.

## 2. Verify from outside

What you think is closed and what's closed are different things.

```bash
# From outside your network (a phone hotspot works)
nmap -Pn -p- YOUR_PUBLIC_IP

# Through your CDN or tunnel: request every hostname you own and check which ones answer
for h in $(cat hostnames.txt); do
  printf '%s ' "$h"; curl -s -o /dev/null -w '%{http_code}\n' --max-time 5 "https://$h"
done
```

Turn UPnP off on your router, and check its admin page isn't reachable from the internet.

## 3. Docker bypasses the host firewall

Published ports are NAT'd before they reach the chains `ufw` manages, so `ufw` rules don't apply. Bind published ports to `127.0.0.1` or a VPN address (`examples/01-docker-port-binding`). Dev containers count: a throwaway Postgres published on `0.0.0.0` is reachable from your LAN and your VPN.

## 4. Reach admin from away: VPN, not port forward

A service that listens only on a Tailscale (or WireGuard) address has no open port on your router. A scan finds nothing.

A VPN is a way in, not a limit on what's reachable:
- Write a **narrow** policy, and put no allow-all rule above it.
- Give friends and family only what they need (one port on one host).
- Add policy **tests** (`examples/02-tailscale-policy-tests`) that fail if a guest can reach SSH, the Kubernetes API or the NAS.
- Verify on the device that enforces it, not just in the admin console: read the compiled packet filter or try the connection from a guest device.
- Remove old overlay networks. A forgotten VPN network that exposes a node's API to every member of it is an open door.

## 5. Be hard to map

Attackers start with reconnaissance.
- **Certificates**: public CAs log every certificate in Certificate Transparency logs, so one certificate per app is a list of your apps. Use a wildcard certificate.
- **DNS**: don't publish records for internal services. Resolve internal names with split-horizon DNS, so they exist only inside.
- **Edge filtering**: a CDN's free plan can often allow only the countries your users are in and block known crawlers. It cuts noise; it doesn't stop a determined attacker.

## 6. Authentication in front of everything

- SSO with two-factor, **default-deny**: a new app is locked until you write an allow rule.
- Apps with no login of their own rely on the proxy's SSO. Anything that reaches them directly skips it, so give them their own admin user too, and keep them off networks other things can reach.
- **Check the client IP your login page sees.** Behind a tunnel, traffic can look like it all comes from one or two internal addresses, which makes per-IP brute-force protection useless. Only trust the forwarded client address header when the request comes from the tunnel itself (configure the proxy's trusted-proxy list).
- Hardware keys on the accounts that can take everything down: your Git host, DNS/CDN, password manager, secrets manager.

## 7. SSH

Keys only, limited users, limited listen address (`examples/03-ssh-hardening`).

Make hardening part of provisioning that is *enforced* and *checked*. In the example audit, hardening existed as a role that was never actually included, so four of six nodes still allowed passwords. Check what is really running:

```bash
sudo sshd -T | grep -E 'passwordauthentication|permitrootlogin|allowusers|listenaddress'
```

An SSH key is only as strong as what it unlocks. If automation needs passwordless sudo, that key is root everywhere. Options: a separate automation key with a narrower sudoers rule, a hardware-backed key for humans, or a bastion.

## 8. Updates and supply chain

`examples/04-updates-and-supply-chain`.

- Automatic *security* updates on every node. Check the state: package caches months old and one node a year behind were found in the example audit.
- Delay dependency updates a few days; don't let security-related updates merge on their own.
- Pin images to a digest. Count how many of your containers aren't pinned, and treat `:latest` as a bug.
