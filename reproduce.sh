#!/usr/bin/env bash

# Builds the site repeatedly and counts the distinct contents of each file
# published by two pages. Exits with status 1 if any file is a mix of both.
#
# Usage: ./reproduce.sh [builds]
# Set HUGO to test another binary, e.g. HUGO=/path/to/hugo ./reproduce.sh

set -euo pipefail

cd "$(dirname "$0")"

hugo=${HUGO:-hugo}
builds=${1:-200}
files=(page/index.html leaf/index.html leaf/data.txt branch/index.html branch/data.txt)

tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

"$hugo" version

for ((i = 0; i < builds; i++)); do
  rm -rf "$tmp/public"
  "$hugo" --quiet --destination "$tmp/public"
  for f in "${files[@]}"; do
    content=$(tr '\n' '~' < "$tmp/public/$f")
    case $content in
      short~ | much-longer~) status=ok ;;
      *) status=MIXED ;;
    esac
    printf '%-18s %-6s %s\n' "$f" "$status" "$content" >> "$tmp/results"
  done
done

printf '\nResults of %d builds (~ is a newline):\n\n' "$builds"
sort "$tmp/results" | uniq -c

! grep -q ' MIXED ' "$tmp/results"
