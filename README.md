# Hugo GitHub Issue #15521

Details: <https://github.com/gohugoio/hugo/issues/15521>

Description: Warn when a folder contains both index.md and _index.md (silent content loss)

## Instructions

Clone this branch of the repository and build the site.

```text
git clone --single-branch -b hugo-github-issue-15521 https://github.com/jmooring/hugo-testing hugo-github-issue-15521
cd hugo-github-issue-15521
hugo server
```

## Content

```text
content/
├── p1/
│   ├── _index.md
│   ├── foo.md
│   └── index.md
└── p2/
    ├── _index.en.md
    ├── foo.en.md
    └── index.de.md
```

## Desired

A warning for both `p1` and `p2`.

## Actual

No warning. Each directory is treated as a leaf bundle, and everything else in it is silently dropped.

Published:

- `/en/p1/` (`content/p1/index.md`)
- `/de/p2/` (`content/p2/index.de.md`)

Not published:

- `content/p1/_index.md`
- `content/p1/foo.md`
- `content/p2/_index.en.md`
- `content/p2/foo.en.md`
