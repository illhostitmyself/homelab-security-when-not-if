#!/usr/bin/env bash
# Needs: restic, with RESTIC_REPOSITORY and RESTIC_PASSWORD_FILE set (see README).
# Run it from cron or a systemd timer, and alert on a non-zero exit.
set -euo pipefail

scratch="$(mktemp -d)"
trap 'rm -rf "$scratch"' EXIT

restic check
restic restore latest --target "$scratch" --include "/srv/data/important"

# Replace with something you know must exist and be non-empty.
test -s "$scratch/srv/data/important/KNOWN_FILE"
echo "restore test passed"
