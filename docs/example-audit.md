# An example audit (anonymised)

Based on a real audit of a homelab that its owner considered "pretty secure". Hostnames, addresses, account names, app-specific settings and dates are removed or generalised. Use it as a template: for each finding, ask whether your lab has the same gap.

The owner's summary: almost none of it was exotic. It was defaults, leftovers, convenience shortcuts and a forgotten rule or two.

## Attack chains found

| # | Chain | Why it worked | Fix |
|---|---|---|---|
| 1 | **Repo write = cluster root** | A GitOps tool auto-deploys the main branch, and four old collaborator accounts still had write access | Remove stale collaborators; require review; hardware keys on the Git host |
| 2 | **Any pod reaches every database** | One shared five-character default password for Postgres and Redis, in git history for almost two years | A user and random password per app; network policy so only that app reaches its database; scan full history |
| 3 | **2FA seeds readable** | The SSO's storage encryption key was the placeholder sentence from the example config | Generate a real key; grep configs for placeholders |
| 4 | **A guest reaches all backups** | The NAS allowed anonymous SMB reads of the share holding every volume backup | Authenticated shares only; backups append-only; backups off the NAS |
| 5 | **Friend's VPN device reaches the whole network** | An allow-all rule sat above the narrow rule written for the friend | Remove the allow-all; add policy tests; verify on the enforcing device |
| 6 | **Rack display token can rewrite any app** | A long-lived token with cluster-wide patch rights, with a copy on an entry-point device | Limit to a handful of verbs by admission policy; short-lived tokens (still to do) |

## Other findings

- A node was still joined to a forgotten overlay VPN from years earlier, exposing its API, kubelet, SSH and NFS to every member.
- Four of six nodes accepted SSH passwords because hardening was never included in provisioning.
- The cluster join token sat in a world-readable service unit file on every node.
- 27 app definitions held secrets in plaintext.
- No automatic security updates; package caches 32 to 403 days old.
- No Pod Security labels on any namespace: 47 of 117 pods could run as root, 68 mounted an API token they didn't need.
- Several public apps could send to `0.0.0.0/0` on 80 and 443 with no private-range exclusion.
- 125 containers had no image digest pin; a few used `:latest`.
- A dev database published on `0.0.0.0` (Docker bypasses the host firewall).
- An agent session held a cluster-admin kubeconfig and an SSH key with passwordless sudo on every node.
- An admin page was publicly reachable for about 11 days because a stale browser tab flipped its auth setting. Visitors in that time: headless browsers on a timer, and scanners probing for WordPress and `.git/config`. What it leaked was read-only: node names, internal IPs, the app list, volume names.

## What the fixes looked like

| Tier | Change |
|---|---|
| 1 | Public by default became private by default. Two public doors remain. Everything else is VPN-only. SSO default-deny with 2FA on every allow rule. SSH key-only on every node. Delayed dependency updates. Automatic security updates |
| 2 | Public apps non-root, read-only, no capabilities, no API token. A dedicated DMZ node. Per-app database users. Secrets in a secrets manager. Egress limited to DNS, called apps and HTTPS minus private ranges |
| 3 | Audit and node security logs into the log store with alerts for secret reads, pod exec, RBAC changes, unexpected SSH. A dead man's switch. A written runbook |

The day the alerts were finished, a power cut took most nodes offline. The new alerts flagged all of it, so at least they were known to work.

## Still open (honest list)

Worth keeping one for your own lab:
- the network is flat (no VLANs, no firewall appliance);
- backups were nightly to the same NAS shelf as the cluster, and an off-site copy was not set up yet;
- the DMZ node still runs storage and monitoring agents;
- CI was off, so secret scanning in CI wasn't running;
- an SSH key is root everywhere because automation needs passwordless sudo;
- a short-lived token replacement for the rack display is still on the list.
