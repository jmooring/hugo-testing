# Hugo GitHub Issue #15694

Details: <https://github.com/gohugoio/hugo/issues/15694>

Description: Shared page resource links to a copy in another role

## Instructions

Clone this branch of the repository.

```text
git clone --single-branch -b hugo-github-issue-15694 https://github.com/jmooring/hugo-testing hugo-github-issue-15694
cd hugo-github-issue-15694
```

The site has two roles (guest, member) and two versions (v1, v2). The page
bundle `content/b` has one shared `index.md` and one shared page resource
(`a.txt`) with no role identifier. The resource is published only under v2
(the default version) for each role.

The problem is intermittent, so a single build may produce the correct result.
Run 20 clean builds and print the link rendered on each v1 page:

```text
for i in $(seq 1 20); do rm -rf public && hugo --quiet && grep -o 'src="[^"]*"' public/*/v1/b/index.html; done
```

Removing `public` before each build ensures that stale output from a previous
build doesn't mask the result.

Expected (every build):

```text
public/guest/v1/b/index.html:src="/guest/v2/b/a.txt"
public/member/v1/b/index.html:src="/member/v2/b/a.txt"
```

Actual: in most builds, at least one v1 page links to the copy published under
the other role. For example:

```text
public/guest/v1/b/index.html:src="/member/v2/b/a.txt"
```

The problem is reproduced if any line shows a role mismatch between the page
path and the `src` path.

Setting `markup.goldmark.duplicateResourceFiles = true` is a workaround.
