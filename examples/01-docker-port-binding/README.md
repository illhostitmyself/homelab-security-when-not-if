# Docker port binding

After `docker compose up -d`, check what is actually listening:

```bash
ss -tlnp | grep -E '808[0-9]'
```

Then, from a machine **outside** your network (a phone hotspot works), scan your public IP:

```bash
nmap -Pn YOUR_PUBLIC_IP
```

If something you didn't expect answers, that's your next fix. Also turn off UPnP on your router so nothing opens ports behind your back.
