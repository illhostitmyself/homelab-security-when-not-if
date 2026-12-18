# Case studies and numbers from the video

What each source says, and what it does **not** say. Read the originals: summaries drift.

## AI is speeding attackers up

**Anthropic, November 2025.** Anthropic reported that a group it assessed with high confidence to be Chinese state-sponsored used AI to perform 80-90% *of the campaign* against roughly thirty global targets, and succeeded in a small number of cases. Note the wording: a share of the campaign, not a claim that AI broke in everywhere.
- https://www.anthropic.com/news/disrupting-AI-espionage

**Google / Mandiant M-Trends 2026.** Mean time-to-exploit fell from 63 days in 2018 to -1 day in 2024 and an estimated -7 days in 2025: on average, exploitation begins before a patch exists. The same coverage is careful: 2025 was not the year breaches were the direct result of AI. AI is used to speed up reconnaissance, social engineering and malware development.
- https://www.helpnetsecurity.com/2026/03/24/mandiant-m-trends-2026/

Take-away: AI speeds attackers up. It does not replace the usual entry points, which is why the usual fixes still work.

## Being exposed is enough

**Palo Alto Unit 42 (2021, before AI tooling).** 80% of 320 honeypots exposing services were compromised within 24 hours, and one actor compromised 96% of 80 Postgres honeypots within 30 seconds. Honeypots invite attacks, so treat it as "how fast", not "how likely".
- https://unit42.paloaltonetworks.com/exposed-services-public-clouds/

**Ollama servers on the internet (2026).** SentinelLABS and Censys found 175,108 publicly reachable Ollama hosts in 130 countries, roughly 48% advertising tool-calling. The cause: Ollama bound to all interfaces, with no authentication. Same lesson as `examples/01-docker-port-binding`.
- https://www.sentinelone.com/labs/silent-brothers-ollama-hosts-form-anonymous-ai-network-beyond-platform-guardrails/
- https://www.scworld.com/brief/report-internet-exposed-ollama-ai-servers-widespread

## A homelab is a way into something bigger

**LastPass, 2022.** Attackers exploited a vulnerable Plex Media Server (CVE-2020-5741, an authenticated RCE) on a DevOps engineer's home Windows PC that never had the vendor's security updates, installed a keylogger and captured the master password after two-factor. Your lab doesn't have to be important to be a way in.
- https://securityaffairs.com/143129/hacking/lastpass-hack-unpatched-plex.html
- https://www.malwarebytes.com/blog/news/2023/03/lastpass-breach-investigation-reveals-remote-work-weak-link

## Updates cut both ways

**Nx "s1ngularity", August 2025.** Eight malicious Nx releases were live for about 5 hours 20 minutes and ran locally installed AI CLI tools with permission-skipping flags to inventory wallets, SSH keys and `.env` files. Fixes that help: delay updates a few days, don't auto-merge, pin by digest or lockfile, and keep secrets off developer machines where you can (`examples/04-updates-and-supply-chain`).
- https://snyk.io/blog/weaponizing-ai-coding-agents-for-malware-in-the-nx-malicious-package/
- https://www.theregister.com/2025/08/27/nx_npm_supply_chain_attack/

## Backups are a target

**Sophos survey of 2,974 IT/security professionals.** 94% of organizations hit by ransomware said attackers tried to compromise their backups, and 57% of attempts succeeded. Median recovery cost was $3M with compromised backups versus $375K without.
- https://www.sophos.com/en-us/blog/the-impact-of-compromised-backups-on-ransomware-outcomes

**WantToCry.** Copies files off over authenticated SMB, encrypts the copies on the attacker's infrastructure and writes them back, so no encryptor runs on the victim and endpoint tools struggle to flag it. Backups on the same NAS, writable from the same network, are in reach.
- https://www.sophos.com/en-us/blog/wanttocry-ransomware-remotely-encrypts-files

## Caveat on the research

Some of these are vendor reports and news coverage, not independent measurements. Where a number matters to a decision, go to the original source.
