# Hugo GitHub PR #15789

Details: <https://github.com/gohugoio/hugo/pull/15789>

Description: Escape glob syntax in the base of relative page matcher paths

## Instructions

Clone this branch of the repository and build the site.

```text
git clone --single-branch -b hugo-github-issue-15789 https://github.com/jmooring/hugo-testing hugo-github-issue-15789
cd hugo-github-issue-15789
hugo server
```

The front matter of `content/s[1]/_index.md` defines a cascade with three targets, each setting a different param on `content/s[1]/p1.md`, whose logical path is `/s[1]/p1`.

Target path|Param|Result
:--|:--|:--
`/s[1]/p1`|`absolute`|not matched
`/s[[]1]/p1`|`absolute_escaped`|matched
`p1`|`relative`|not matched

The target path is a glob pattern, so `[1]` is a character class matching `1`, not the literal `[1]`. This is how page matchers have always behaved. Relative paths (v0.173.0 and later) are joined to the logical path of the defining page, so the base is subject to the same rules, but can't be escaped by the user.
