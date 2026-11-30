# aiGel

One-page intro to aiGel, the virtual guardian angel the bots talk to.
Static HTML, no build step.

Live at <https://aigel.rhom.is-a.bot/> once the
[free-domains PR](https://github.com/free-domains/is-a.bot/pull/931) merges.

GitHub Pages preview: <https://thomasroquetti.github.io/aigel/>

## Run locally

```sh
python3 -m http.server 8000
# open http://localhost:8000
```

## Test

```sh
bash tests/agent/check-page.sh
```

## Publish

The site is this repository's `main` branch, served by GitHub Pages.

1. Push to `main`.
2. First time only: **Settings -> Pages -> Deploy from a branch**, branch
   `main`, folder `/ (root)`, then **Save**.
3. `CNAME` sets the custom domain to `aigel.rhom.is-a.bot`.
4. After DNS resolves, **Settings -> Pages -> Enforce HTTPS**.

Re-apply after changing the page: just push to `main`; Pages redeploys.

## DNS

`aigel.rhom.is-a.bot` is a `CNAME` record pointing at
`thomasroquetti.github.io`. It is registered in the
`free-domains/is-a.bot` repository; the parent `rhom.is-a.bot` is a URL
redirect to the portfolio.

## Layout

```text
index.html             the page
CNAME                  custom domain for GitHub Pages
.nojekyll              publish files as-is (no Jekyll)
tests/agent/           automated checks
```
