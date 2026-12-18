# Kubernetes pod security

Find pods that would break the rule before you enforce it:

```bash
kubectl label --dry-run=server --overwrite ns --all pod-security.kubernetes.io/enforce=restricted
```

Label the DMZ node: `kubectl label node YOUR_NODE example.com/zone=dmz`, and taint it so only the apps you choose run there.

The DMZ is not airtight if that node still runs storage and monitoring agents. It slows an attacker down and buys you time.
