# Tailscale policy with tests

A VPN gives people an encrypted way in. It does not limit what they can reach: your policy does.

The audit behind the video found an allow-all rule sitting above the narrow rule written for a friend, so their device could reach the whole home network. The `tests` block makes that mistake impossible to save: if a guest can reach SSH or the NAS, the policy is rejected.

A service that listens only on the tailnet has no open port on your router, so an outside scan finds nothing.
