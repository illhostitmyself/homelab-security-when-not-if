# Updates and the supply chain

Updates cut both ways.

- **Unattended security upgrades** (`20auto-upgrades`) are probably the cheapest fix on the list.
- **Let updates wait a few days** before they are proposed (`renovate.json`, `minimumReleaseAge`) and **don't let them merge on their own**. A fresh malicious change can look just like a real one, and no automatic protection will catch it. Dependabot has a similar `cooldown` option.
- **Pin images to a digest**, a fingerprint of one exact image, so nobody can swap the code under the same name:

```yaml
image: ghcr.io/example/app:1.2.3@sha256:REPLACE_WITH_THE_DIGEST
```

Get a digest with `docker buildx imagetools inspect ghcr.io/example/app:1.2.3`.
