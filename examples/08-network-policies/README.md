# Network policies

Apply `default-deny.yaml`, then `egress-allow.yaml` (egress only; add ingress rules for your proxy). Test from inside a pod:

```bash
kubectl -n public-apps exec deploy/media-server -- wget -qO- --timeout=3 http://YOUR_NAS_IP   # should fail
```

Without Kubernetes: use your firewall, and a VLAN per trust zone (smart devices, guests, servers).

A container with no root, no host mounts and no egress has nowhere left to go. This doesn't stop the break-in, only what comes after.
