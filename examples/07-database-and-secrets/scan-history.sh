#!/usr/bin/env bash
# Needs: gitleaks (https://github.com/gitleaks/gitleaks) or trufflehog.
# Scan the FULL history. A shallow search isn't enough: git never forgets, and a
# deleted secret may still live in an old commit.
set -euo pipefail

repo="${1:-.}"

# gitleaks scans the whole history by default.
gitleaks git --redact -v "$repo"

# Or:
# trufflehog git "file://$(realpath "$repo")" --only-verified
#
# If it finds something: rotate the secret first, then clean the history.
