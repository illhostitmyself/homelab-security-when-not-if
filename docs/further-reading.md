# Further reading

Official docs first, then tools. Everything here is linked from the video's research or the examples. Check the version of the docs against the version you run.

## Docker and containers
- Docker, packet filtering and firewalls (why published ports skip your host firewall): https://docs.docker.com/engine/network/packet-filtering-firewalls/
- Docker, publishing ports (binding to an address): https://docs.docker.com/engine/network/port-publishing/
- Docker security overview: https://docs.docker.com/engine/security/
- OWASP Docker Security Cheat Sheet (non-root, read-only, capabilities, the Docker socket): https://cheatsheetseries.owasp.org/cheatsheets/Docker_Security_Cheat_Sheet.html

## Kubernetes
- Pod Security Admission: https://kubernetes.io/docs/concepts/security/pod-security-admission/
- Configure service accounts (and turning off the automounted token): https://kubernetes.io/docs/tasks/configure-pod-container/configure-service-account/
- Encrypting Secret data at rest: https://kubernetes.io/docs/tasks/administer-cluster/encrypt-data/
- Network Policies: https://kubernetes.io/docs/concepts/services-networking/network-policies/
- Auditing: https://kubernetes.io/docs/tasks/debug/debug-cluster/audit/
- RBAC good practices: https://kubernetes.io/docs/concepts/security/rbac-good-practices/

## Tailscale
- Policy file syntax, including `tests`: https://tailscale.com/kb/1337/acl-syntax and https://tailscale.com/docs/reference/syntax/policy-file
- Note: the policy file is default-deny when it has an `acls` section, and allow-all when it has none.

## Secrets and supply chain
- gitleaks: https://github.com/gitleaks/gitleaks
- trufflehog: https://github.com/trufflesecurity/trufflehog
- Renovate configuration options (`minimumReleaseAge`, `pinDigests`): https://docs.renovatebot.com/configuration-options/

## Backups
- restic documentation: https://restic.readthedocs.io/
- rest-server (append-only mode): https://github.com/restic/rest-server

## Monitoring and detection
- Healthchecks.io (an outside service for a dead man's switch): https://healthchecks.io/docs/
- Grafana Loki alerting and recording rules: https://grafana.com/docs/loki/latest/alert/

## Incidents and numbers

See [`case-studies.md`](case-studies.md).
