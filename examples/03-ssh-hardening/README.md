# SSH hardening

- Keys only. Make it an enforced step of your provisioning: in the audit, some nodes still accepted passwords because hardening wasn't enforced.
- A key is only as safe as what it unlocks. Passwordless sudo means that one key is root on every machine.
- Consider a key that lives on a hardware token and needs a touch:

```bash
ssh-keygen -t ed25519-sk -C "homelab"
```

Needs OpenSSH 8.2+ and a FIDO2 token. Use the same kind of key on GitHub, Cloudflare and your password manager.
