# Hardened container

Check what a running container really has:

```bash
docker inspect --format 'user={{.Config.User}} readonly={{.HostConfig.ReadonlyRootfs}} caps_drop={{.HostConfig.CapDrop}} sec={{.HostConfig.SecurityOpt}}' CONTAINER_NAME
docker inspect --format '{{range .Mounts}}{{.Source}} -> {{.Destination}} (rw={{.RW}}){{"\n"}}{{end}}' CONTAINER_NAME
```

Some apps need a writable path or a capability. Add exactly that, and nothing else.
