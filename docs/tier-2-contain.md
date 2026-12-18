# Tier 2: contain a breach

Goal: a shell inside one container should be a dead end.
Examples: `05`, `06`, `07`, `08`.

## 1. The container

`examples/05-hardened-container`. In order of payoff:

1. **Non-root.** The attacker doesn't start with admin rights.
2. **Read-only root filesystem**, with `tmpfs` or a volume only where the app must write.
3. **Drop all capabilities**, add back only what the app proves it needs.
4. **`no-new-privileges`**, so it can't climb back to root through a setuid binary.
5. **Read-only data mounts.** A media server needs to read media, not edit or delete it. Let another service do the writing.
6. **Never mount the Docker socket.** Access to it is root on the host; a read-only mount doesn't change that, because the API over the socket still lets a caller start a privileged container.

## 2. Enforce it in Kubernetes

`examples/06-kubernetes-pod-security`. Pod Security Admission makes the cluster enforce this per namespace, instead of trusting every chart.

Roll out safely:
1. `warn` and `audit` at `restricted` first, and read what would break.
2. Fix or exempt (with a written reason) the workloads that can't comply.
3. Switch on `enforce`.

Also: a pod gets a service-account API token mounted by default. Most apps never talk to the API. Set `automountServiceAccountToken: false`.

Secrets are stored in etcd as plain text unless you turn on encryption at rest (`--encryption-provider-config`). Turning it on does not re-encrypt existing objects; rewrite them afterwards.

## 3. Where it runs

An escape lands on the host. If that host holds the cluster's keys, storage credentials and every Secret, you've lost everything.

- Put internet-facing apps on their own node (a **DMZ**): no control-plane role, no NAS credentials, tainted so only the apps you choose land there.
- Be honest about it. If that node also runs storage and monitoring agents, an escape gets some credentials and some data. It slows an attacker and buys time. It's not a hard stop.
- Without Kubernetes: don't run internet-facing apps on the machine that holds your NAS credentials. Put IoT and guests on their own VLAN; on a flat network a compromised smart plug can reach your server's admin ports.

## 4. Lateral movement

Assume the attacker will try to move sideways, and make each step cost something.

- **One database user per app**, own random password, only that app can reach the database port (`examples/07-database-and-secrets`, `examples/08-network-policies`). A shared default password in git for two years meant any popped pod reached every database.
- **Secrets out of config files** and into a secrets manager. Scan the **full history** (`scan-history.sh`): git never forgets.
- **Who can read secrets?** In the example audit, nine service accounts outside the system namespace could read every Secret. `kubectl auth can-i` finds them.
- **Placeholder values from example configs** are a classic: an encryption key left as the example's sample sentence protects nothing.
- **Old collaborators.** Anyone with write access to the repo that deploys your lab can deploy to your lab. Audit them.
- **Long-lived tokens with too much power.** List every token and service-account credential, what it can do, and where copies live. Cut powerful ones to the verbs the job needs (for example with a validating admission policy), and move toward short-lived credentials. Files like cluster join tokens should be readable by root only.
- **AI agents.** An agent running as you has your kubeconfig, SSH keys and Git login, and its actions look like yours in the logs. Give agents their own weaker identities, and let something else approve deploys.

## 5. Egress

Most of us filter what comes in. `examples/08-network-policies/egress-allow.yaml`:

- DNS,
- the specific apps a workload calls,
- HTTPS to the internet **excluding private ranges**, so the pod can't reach your NAS, router admin page, or other VLANs.

Check your existing rules for `0.0.0.0/0 on 80/443` with no private-range exclusion: that rule lets a pod reach everything on your LAN over HTTP(S).

A workload with no root, no host mounts and no egress has nowhere left to go. It doesn't stop the break-in, only what comes after.
