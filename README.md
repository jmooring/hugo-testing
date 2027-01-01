# Hugo GitHub Issue #15956

Details: <https://github.com/gohugoio/hugo/issues/15956>

Description: Page collision can publish a mix of both pages

## Instructions

Clone this branch of the repository and run the script, which builds the site 200 times.

```text
git clone --single-branch -b hugo-github-issue-15956 https://github.com/jmooring/hugo-testing hugo-github-issue-15956
cd hugo-github-issue-15956
./reproduce.sh
```

The problem is intermittent. If you do not see any `MIXED` results, increase the number of builds, e.g. `./reproduce.sh 1000`. Do not use `hugo server`; by default it renders to memory, which does not reproduce the problem.

The site has three collisions, each between a page titled `short` and a page titled `much-longer`:

Pages|Published files
:--|:--
`page-1.md`, `page-2.md`|`page/index.html`
`leaf-1/`, `leaf-2/`|`leaf/index.html`, `leaf/data.txt`
`branch-1/`, `branch-2/`|`branch/index.html`, `branch/data.txt`

Each published file should contain either `short` or `much-longer`. A mixed file contains `short`, a newline, and then the end of `much-longer`.
