#!/usr/bin/env bash
# Builds each content/{plain,hooks}/<el>/form-NN.md in isolation with two Hugo
# binaries and reports differences. Usage: ./compare.sh <hugo-v1> <hugo-v2>
set -uo pipefail
v1=$1 v2=$2
root=$(pwd)
out=$root/compare
rm -rf "$out" && mkdir -p "$out"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

build() {
  local bin=$1 sec=$2 page=$3
  rm -rf "$tmp/content" "$tmp/public"
  mkdir -p "$tmp/content/$sec" && cp "$page" "$tmp/content/$sec/p.md"
  if ! "$bin" -s "$root" --contentDir "$tmp/content" -d "$tmp/public" --logLevel error >/dev/null 2>"$tmp/err"; then
    echo "ERROR: $(grep -o 'error calling Content: .*' "$tmp/err" | sed -E 's/.*p.md:[0-9:]+": //; s/.*error calling [A-Za-z.]+: //' | head -1)"
    return
  fi
  sed -n '/<main>/,/<\/main>/p' "$tmp/public/$sec/p/index.html" | sed '1,2d;$d' | grep -v '^\s*$'
}

printf '| section | element | form | input | result |\n|-|-|-|-|-|\n' > "$out/summary.md"
for page in content/{plain,hooks}/${ELEMENTS:-*}/form-*.md; do
  sec=$(cut -d/ -f2 <<<"$page") el=$(cut -d/ -f3 <<<"$page") n=$(basename "$page" .md)
  form=$(grep -m1 '^  form:' "$page" | sed "s/^  form: '//; s/'\$//; s/''/'/g")
  a=$(build "$v1" "$sec" "$page") b=$(build "$v2" "$sec" "$page")
  if [[ $a == "$b" ]]; then status=same
  elif [[ $b == ERROR* && $a != ERROR* ]]; then status='**v2 error**'
  elif [[ $a == ERROR* && $b != ERROR* ]]; then status='v1 error'
  else status='**differs**'
  fi
  printf '| %s | %s | %s | `%s` | %s |\n' "$sec" "$el" "$n" "${form//|/\\|}" "$status" >> "$out/summary.md"
  if [[ $status != same ]]; then
    { echo "### $sec/$el/$n  $form"; echo '--- v1'; echo "$a"; echo '--- v2'; echo "$b"; echo; } >> "$out/diff.txt"
  fi
done
echo "$(grep -c same "$out/summary.md") same, $(grep -vc same "$out/summary.md") not same (incl. 2 header rows)"
