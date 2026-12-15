# Hugo GitHub Issue #15768

Details: <https://github.com/gohugoio/hugo/issues/15768>

Description: Multihost detection ignores whether languages are enabled

## Instructions

Clone this branch of the repository.

```text
git clone --single-branch -b hugo-github-issue-15768 https://github.com/jmooring/hugo-testing hugo-github-issue-15768
cd hugo-github-issue-15768
```

The home page template prints `{{ hugo.IsMultihost }}|{{ .Permalink }}`.

### Case 1

`case-1.toml` defines three languages, each with its own `baseURL`. The `fr` language is disabled. With two languages enabled, this is a multihost project.

```text
rm -rf public && hugo --quiet --config case-1.toml
cat public/en/index.html public/de/index.html
```

Expected:

```text
true|https://en.example.org/
true|https://de.example.org/
```

Actual: `hugo.IsMultihost` is `false`. The English site is published to the root of `public`, `public/en/index.html` is a redirect, and the German permalink is `https://de.example.org/de/`.

### Case 2

`case-2.toml` defines a root `baseURL`. The `en` and `de` languages don't define a `baseURL`. Only the disabled `fr` language defines one, so this is a single-host project.

```text
rm -rf public && hugo --quiet --config case-2.toml
cat public/index.html public/de/index.html
```

Expected:

```text
false|https://example.org/
false|https://example.org/de/
```

Released versions produce the expected output for case 2 only because the case 1 bug hides it. With the case 1 bug fixed and nothing else changed, `hugo.IsMultihost` is `true`, and each language is published to its own directory with the same `baseURL`.
