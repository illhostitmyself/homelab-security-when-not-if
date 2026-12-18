# Who can read your secrets? (Kubernetes)

```bash
# What can this service account do?
kubectl auth can-i --list --as=system:serviceaccount:NAMESPACE:SERVICE_ACCOUNT

# Who can read secrets cluster-wide?
kubectl auth can-i get secrets --all-namespaces --as=system:serviceaccount:NAMESPACE:SERVICE_ACCOUNT
```

Scope access with a namespaced `Role` on named secrets, not a `ClusterRole` that reads them all:

```yaml
apiVersion: rbac.authorization.k8s.io/v1
kind: Role
metadata: {name: read-own-secret, namespace: app-one}
rules:
  - apiGroups: [""]
    resources: ["secrets"]
    resourceNames: ["app-one-db"]
    verbs: ["get"]
```

Hunt for long-lived tokens with more power than their job needs, and cut them down. Keep join tokens in a file only root can read (`chmod 600`, owned by root).

The same goes for AI agents: an agent running as you has your kubeconfig, SSH keys and GitHub login, and looks exactly like you in the logs. Give agents their own weaker identities, and let something else (you) approve what gets deployed.
