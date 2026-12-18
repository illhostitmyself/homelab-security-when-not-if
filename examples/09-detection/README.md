# Detection

Tier three starts with knowing it happened. In the audit, the log store had a full disk and rejected every write, the proxy logged at debug level so rotation kept about three and a half hours, and Kubernetes had no API audit log at all.

Before alerts, check:

- the log store has room, and retention is days, not hours;
- the Kubernetes API audit log is turned on and shipped off the node;
- node auth logs are shipped.

Then alert on what an attacker has to do: read a secret they shouldn't, open a shell in a pod, change permissions, log in over SSH from somewhere unexpected. Then **watch the watchers** with the dead man's switch. For a full monitoring setup, see the channel's monitoring video.
