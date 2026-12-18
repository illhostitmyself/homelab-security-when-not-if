# Tier 3: assume breach

Goal: know it happened, keep your data, act calmly.
Examples: `08`, `09`, `10`. Plan: [`incident-response.md`](incident-response.md).

## 1. Can you even tell?

A compromise scan of a "pretty secure" lab found no intrusion, but showed the lab couldn't have detected one:
- the log store's disk was full and it had rejected every write, so a week of queries came back empty;
- the reverse proxy logged at debug level, so rotation kept about three and a half hours of access logs;
- Kubernetes had no API audit log.

Fix the plumbing before writing alerts: free space and a retention that's days (set it on purpose), audit log on and shipped off the node, node auth logs shipped.

## 2. Alert on what an attacker has to do

`examples/09-detection/loki-rules.yaml`. You don't need to recognise the exploit; you need to catch the steps that follow:
- a Secret read by an identity that doesn't normally read it,
- an admin credential used from a machine it doesn't normally come from,
- a shell opened in a pod (`exec`),
- RBAC changes,
- SSH login from outside your network and VPN.

Test each alert by doing the thing on purpose.

## 3. Watch the watchers

An attacker who knows what they're doing will blind you first. Add an alert that's *always firing* and route it to an outside service that raises the alarm when it stops (`Watchdog` in `examples/09-detection/alerts.yaml`; Healthchecks.io is one option). If monitoring dies, something outside notices the silence.

## 4. Backups they can't touch

`examples/10-backups`.

- **3-2-1**: three copies, two kinds of storage, one off site.
- **Off site doesn't mean cloud**: rotating encrypted USB disks, or a small box at a friend's place on your tailnet that takes encrypted backups it can add to but never delete (`rest-server --append-only`).
- Check where your backups really are. Backups on the same NAS shelf as the data, writable from the same network, with an anonymous-readable share, fail together with the data.
- **Restore on a schedule.** Restore a small volume into a scratch namespace and compare; once a quarter restore from the off-site copy. A snapshot you've never restored is a hope, not a backup.

## 5. The first hour

Panic makes bad decisions. Write the plan now, keep a copy that works when everything is down. [`incident-response.md`](incident-response.md) has the order.

### GitOps traps

- A GitOps tool with self-heal (Argo CD, Flux) undoes manual scaling and isolation within minutes. **Disable auto-sync first.** A parent application can self-heal its children, so check the parent too.
- Prefer the smallest step that stops it, and prefer scaling to zero over deleting, so evidence stays.
- To isolate a suspect pod but keep it running to watch: a deny-all NetworkPolicy in its namespace (`examples/08-network-policies/default-deny.yaml`).

### Evidence to copy off the cluster before cleaning

Into a dated folder on another machine: object manifests, RBAC, pod logs, events, API audit logs, and about 48 hours of node journals.

```bash
mkdir -p evidence-$(date +%F) && cd evidence-$(date +%F)
kubectl get all,ingress,networkpolicy,pvc -A -o yaml > objects.yaml
kubectl get clusterrole,clusterrolebinding,role,rolebinding -A -o yaml > rbac.yaml
kubectl get events -A --sort-by=.lastTimestamp > events.txt
kubectl -n SUSPECT_NAMESPACE logs --all-containers --prefix --timestamps -l app=SUSPECT_APP > pod-logs.txt
# on each node:
sudo journalctl --since "48 hours ago" > node-journal-$(hostname).txt
```

### Rebuild rules

Wipe and reinstall a compromised node (remove it from etcd first if it was a server). Delete the app's data or restore it from before the attack started. Rotate the most powerful credential first.
