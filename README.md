# Hugo GitHub Issue #15931

Details: <https://github.com/gohugoio/hugo/issues/15931>

Description: search: Text in svg, noscript, and template elements is indexed from the summary

## Instructions

Clone this branch of the repository and build the site.

```text
git clone --single-branch -b hugo-github-issue-15931 https://github.com/jmooring/hugo-testing hugo-github-issue-15931
cd hugo-github-issue-15931
rm -rf public && hugo && cat public/_search/meta.json
```

Actual: wsvg, wnoscript, and wtemplate are searchable, and the snippet is Ordinary wsvg wnoscript wtemplate text.

Expected: None of these words is searchable, and the snippet is Ordinary text.
