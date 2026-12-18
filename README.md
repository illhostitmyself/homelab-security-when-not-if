# Homelab security: when, not if

Companion files for the video **AI Will Attack Your Homelab (Here's My 3-Tier Fix)**.

Watch: https://www.youtube.com/watch?v=nNwK1DQ6B98

The video's promise: stop assuming you won't get breached and start limiting the damage when you are. Three tiers, each one covering the failure of the last:

1. **Stop the enemy at the gate**: count your doors, fail closed, VPN-only admin, SSH keys, updates.
2. **You're locked in here with me**: a compromised container should have nowhere to go.
3. **Stay calm in the face of defeat**: know it happened, keep backups they can't touch, have a plan for the first hour.

## What's here

| Path | Video part |
|---|---|
| [`docs/attack-path.md`](docs/attack-path.md) | The attack path and which tier cuts each hop (`body_6`) |
| [`docs/audit-checklist.md`](docs/audit-checklist.md) | One checklist per tier, to run on your own lab (`body_7`-`body_22`) |
| [`docs/incident-response.md`](docs/incident-response.md) | The first-hour plan (`body_22`) |
| [`examples/01-docker-port-binding/`](examples/01-docker-port-binding/) | Docker bypasses your firewall; bind ports on purpose (`body_9`) |
| [`examples/02-tailscale-policy-tests/`](examples/02-tailscale-policy-tests/) | Tailscale policy with tests that fail if a guest reaches SSH or the NAS (`body_8`) |
| [`examples/03-ssh-hardening/`](examples/03-ssh-hardening/) | Keys only, limited users, limited listen address (`body_12`) |
| [`examples/04-updates-and-supply-chain/`](examples/04-updates-and-supply-chain/) | Unattended security upgrades, delayed dependency updates, digest pinning (`body_13`) |
| [`examples/05-hardened-container/`](examples/05-hardened-container/) | Non-root, read-only, no capabilities, no docker.sock (`body_15`) |
| [`examples/06-kubernetes-pod-security/`](examples/06-kubernetes-pod-security/) | Pod Security Admission per namespace, no needless API token (`body_15`) |
| [`examples/07-database-and-secrets/`](examples/07-database-and-secrets/) | A database user per app, scanning git history for secrets (`body_17`) |
| [`examples/08-network-policies/`](examples/08-network-policies/) | Default-deny, and egress limited to DNS, named apps and HTTPS (`body_19`, `body_22`) |
| [`examples/09-detection/`](examples/09-detection/) | Alerts on what an attacker has to do, plus a dead man's switch (`body_20`) |
| [`examples/10-backups/`](examples/10-backups/) | Append-only off-site backups and a scheduled restore test (`body_21`) |

## Go deeper

| Doc | What it gives you |
|---|---|
| [`docs/tier-1-gate.md`](docs/tier-1-gate.md) | Tier 1 in depth: how to count doors, fail closed, verify from outside, VPN, SSO, SSH, updates |
| [`docs/tier-2-contain.md`](docs/tier-2-contain.md) | Tier 2 in depth: container hardening, DMZ, lateral movement, tokens, egress |
| [`docs/tier-3-assume-breach.md`](docs/tier-3-assume-breach.md) | Tier 3 in depth: detection, backups, restore drills, containment with GitOps |
| [`docs/example-audit.md`](docs/example-audit.md) | An anonymised homelab audit: what was found, the chain each finding allowed, the fix |
| [`docs/case-studies.md`](docs/case-studies.md) | The incidents and numbers quoted in the video, with what they do and don't show |
| [`docs/further-reading.md`](docs/further-reading.md) | Every source and official doc, grouped by topic |

## Prerequisites

Each example lists its own needs at the top. In general:

- Docker with Compose v2 for the container examples.
- A Kubernetes cluster (1.25+ for Pod Security Admission) and a CNI that enforces NetworkPolicy, for the Kubernetes examples.
- A Tailscale account for the policy example.
- Everything uses placeholders: `example.com`, `tag:server`, `YOUR_...`. Replace them with your own values. Never commit real credentials.

## How to use it

These are small, self-contained examples of the ideas in the video, not a drop-in setup. Read each file, adapt it to your lab and test it on something you can afford to break. Start with [`docs/audit-checklist.md`](docs/audit-checklist.md): it is the fastest way to find your own gaps.

## Notes and caveats

- These examples are illustrative and were written for this repo. They have not been tested against every platform or version. Check them against your own setup and the upstream documentation.
- The video's cluster has caveats that apply to any lab: the DMZ node still runs storage and monitoring agents, so it slows an attacker down and does not stop them; swapping a long-lived token for a short-lived one is still on the to-do list.
- Nothing here stops a zero-day in an app you must keep public. That is why there are three tiers.

## Credits

Incidents, numbers and official docs are linked in [`docs/case-studies.md`](docs/case-studies.md) and [`docs/further-reading.md`](docs/further-reading.md). The example audit is based on a real homelab audit, with every hostname, address, account, app-specific setting and date removed.

License: MIT.
