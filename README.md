# Hugo GitHub Issue #15775

Details: <https://github.com/gohugoio/hugo/issues/15775>

Description: Page.Aliases does not include the baseURL path

## Instructions

Clone this branch of the repository and build the site.

```text
git clone --single-branch -b hugo-github-issue-15775 https://github.com/jmooring/hugo-testing hugo-github-issue-15775
cd hugo-github-issue-15775
rm -rf public && hugo && cat public/_redirects
```

Expected:

```text
/foo/s1/old-location /foo/s1/p1/ 301
```

Actual:

```text
/s1/old-location /foo/s1/p1/ 301
```

Note that Hugo's own alias files are correct. With `disableAliases = false`, Hugo writes the alias file to `public/s1/old-location/index.html`, which is served at `/foo/s1/old-location/`.
