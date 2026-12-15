# Hugo GitHub Issue #15125

Details: <https://github.com/gohugoio/hugo/pull/15125>

Description: Upgrade to Goldmark v2 (Markdown attribute compatibility)

## Instructions

```text
git clone --single-branch -b hugo-github-issue-15125 https://github.com/jmooring/hugo-testing hugo-github-issue-15125
cd hugo-github-issue-15125
```

Build two Hugo binaries, one with Goldmark v1 (master) and one with Goldmark v2 (PR #15125):

```text
git clone https://github.com/gohugoio/hugo /tmp/hugo-src
cd /tmp/hugo-src
go build -o /tmp/hugo-v1 .
git fetch origin pull/15125/head:pr-15125
git checkout pr-15125
go build -o /tmp/hugo-v2 .
cd -
```

Compare the output:

```text
./compare.sh /tmp/hugo-v1 /tmp/hugo-v2
```

This builds each page in isolation with both binaries and writes `compare/summary.md` and `compare/diff.txt`. It takes about a minute. Set `ELEMENTS=highlight` (or another element name) to limit the run.

## Files

- `gen.sh` generates `content/{plain,hooks}/<element>/form-NN.md`, one page per attribute form per element. The `highlight` element uses a separate set of forms that exercise syntax highlighting options (booleans, strings, ints, `hl_lines` with a single line, a range, or both). The generated content is committed; run `gen.sh` only after changing the forms.
- Pages under `hooks` use the render hooks in `layouts/hooks/_markup`, which dump `.Attributes` (and `.Options` for code blocks) with Go types. Lists, paragraphs, and horizontal rules have no render hooks, so their `hooks` pages render the same as their `plain` pages.
- `scan.sh <dir>...` searches Markdown files for attribute lists that use forms whose behavior changes with Goldmark v2.
- `compare/` contains the output of `compare.sh` for v0.173.0-DEV (master, 2e8494f12) vs PR #15125 (199c55aa0).

Running `hugo` or `hugo server` on the whole site fails, by design: some forms cause errors with one or both Goldmark versions, and `compare.sh` records those as `ERROR` results.
