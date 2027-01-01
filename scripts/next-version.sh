#!/usr/bin/env bash
# Usage: next-version.sh CURRENT < releases.json
# Prints the newest stable release above CURRENT that is at least MIN_AGE_DAYS old.
set -euo pipefail
current=$1
candidate=$(jq -r --argjson days "${MIN_AGE_DAYS:-2}" '
  .[] | select((.draft or .prerelease) | not)
  | select((.published_at | fromdateiso8601) <= (now - $days * 86400))
  | .tag_name | ltrimstr("v") | select(test("^[0-9]+\\.[0-9]+\\.[0-9]+$"))' \
  | { cat; echo "$current"; } | sort -V | tail -n 1)
if [ "${candidate%%.*}" != "${current%%.*}" ] && [ "${ALLOW_MAJOR:-false}" != true ]; then
  echo "Major update $current -> $candidate needs a manual run with allow_major" >&2
  exit 1
fi
echo "$candidate"
