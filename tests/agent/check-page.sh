#!/usr/bin/env bash
# Checks the page and the custom-domain wiring before a deploy.
set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
DOMAIN="aigel.rhom.is-a.bot"

grep -q "<title>aiGel</title>" "$ROOT/index.html"
grep -q "rel=\"canonical\" href=\"https://$DOMAIN/\"" "$ROOT/index.html"
[[ "$(tr -d '[:space:]' < "$ROOT/CNAME")" == "$DOMAIN" ]]
[[ -f "$ROOT/.nojekyll" ]]

echo "ok: page, canonical URL and CNAME are consistent"
