#!/usr/bin/env bash
# Scans Markdown files for attribute lists whose rendering changes with Goldmark v2.
# Usage: ./scan.sh <dir>...
set -uo pipefail
attr='\{[[:space:]]*[.#a-zA-Z][^{}]*\}[[:space:]]*$'
declare -A patterns=(
  [comma-unquoted]='\{[^}]*=[^"'"'"' ,}]+,[^}]*\}'
  [comma-after-quote]='\{[^}]*="[^"]*"[[:space:]]*,[^}]*\}'
  [escaped-quote]='\{[^}]*\\"[^}]*\}'
  [typed-value]='\{[^}]*=(true|false|[0-9.]+|\[[^]]*\])([[:space:]]|,|\})'
)
files=$(grep -rlE --include='*.md' "$attr" "$@" 2>/dev/null)
[[ -z $files ]] && { echo "no attribute lists found"; exit; }
echo "files with attribute lists: $(wc -l <<<"$files")"
echo "attribute lists: $(xargs grep -hE "$attr" <<<"$files" | wc -l)"
for k in "${!patterns[@]}"; do
  hits=$(xargs grep -nE "$attr" <<<"$files" | grep -E "${patterns[$k]}" | grep -vE '^[^:]+:[0-9]+:[[:space:]]*(```|~~~)')
  printf '\n%-18s %s\n' "$k" "$(grep -c . <<<"$hits")"
  head -5 <<<"$hits"
done
