#!/usr/bin/env bash
# Generates content/{plain,hooks}/<element>/form-NN.md, one page per attribute
# form per element.
set -euo pipefail

forms=(
  '{class="foo bar" id="baz"}'
  '{.foo .bar #baz}'
  '{class=foo}'
  '{.foo data-x="y"}'
  '{class=foo,id=bar}'
  '{.a foo=bar,baz=qux}'
  '{class="foo", id="bar"}'
  '{class="foo",id="bar"}'
  "{class='foo bar'}"
  '{title="say \"hi\""}'
  '{data-x=true data-n=3}'
  '{data-x=[1,2]}'
  '{hidden=hidden}'
  '{width=50%}'
  '{data-url=https://example.org/a?b=c&d=e}'
  '{style="color: red;"}'
  '{ .foo }'
  '{.foo-bar_baz}'
  '{#an-id}'
  '{data-foo=""}'
  '{lang=en-US}'
  '{}'
)

hl_forms=(
  '{linenos=true}'
  '{linenos=false}'
  '{linenos="true"}'
  '{linenos=table}'
  '{linenos=inline}'
  '{linenos="inline"}'
  '{linenos=true lineNoStart=10}'
  '{linenos=true lineNoStart="10"}'
  '{linenos=true linenostart=10}'
  '{hl_lines=2}'
  '{hl_lines="2"}'
  '{hl_lines=[2]}'
  '{hl_lines="2-4"}'
  '{hl_lines=["2-4"]}'
  '{hl_lines=[2,"4-5"]}'
  '{hl_lines=[2 "4-5"]}'
  '{hl_lines="2 4-5"}'
  '{hl_lines=[1,3] hl_inline=true}'
  '{style=monokai noClasses=true}'
  '{style="monokai" noClasses="true"}'
  '{anchorLineNos=true lineAnchors=foo linenos=table}'
  '{.myclass #myid linenos=true hl_lines=[2]}'
  '{linenos=true,hl_lines=[2],lineNoStart=10}'
  '{linenos=true, hl_lines=[2], lineNoStart=10}'
  '{tabWidth=8}'
  '{data-x=true data-n=3}'
)

emit() {
  local el=$1 i=$2 f=$3
  case $el in
    blockquote) printf '> Blockquote %d.\n%s\n\n' "$i" "$f" ;;
    heading) printf '## Heading %d %s\n\n' "$i" "$f" ;;
    hr) printf 'Rule %d:\n\n---\n%s\n\n' "$i" "$f" ;;
    list) printf -- '- List %d item\n- item\n%s\n\n' "$i" "$f" ;;
    paragraph) printf 'Paragraph %d.\n%s\n\n' "$i" "$f" ;;
    table) printf '|Table %d|\n|-|\n|cell|\n%s\n\n' "$i" "$f" ;;
    image) printf '![Image %d](a.jpg)\n%s\n\n' "$i" "$f" ;;
    highlight) printf '```go %s\nvar a = 1\nvar b = 2\nvar c = 3\nvar d = 4\nvar e = 5 // %d\n```\n\n' "$f" "$i" ;;
    codeblock) printf '```text %s\nCode block %d\n```\n\n' "$f" "$i" ;;
  esac
}

rm -rf content/plain content/hooks
for sec in plain hooks; do
  mkdir -p content/$sec
  printf -- '---\ntitle: %s\n---\n' "$sec" > content/$sec/_index.md
  for el in blockquote codeblock heading highlight hr image list paragraph table; do
    mkdir -p content/$sec/$el
    printf -- '---\ntitle: %s\n---\n' "$el" > content/$sec/$el/_index.md
    if [[ $el == highlight ]]; then list=("${hl_forms[@]}"); else list=("${forms[@]}"); fi
    for i in "${!list[@]}"; do
      {
        printf -- '---\ntitle: form %02d\nweight: %d\nparams:\n  form: %s\n---\n\n' "$i" "$i" "$(printf '%s' "${list[$i]}" | sed "s/'/''/g; s/^/'/; s/\$/'/")"
        emit "$el" "$i" "${list[$i]}"
      } > content/$sec/$el/$(printf 'form-%02d' "$i").md
    done
  done
done
