#!/bin/bash
# Makes a cloud session ready to build the site with the same Hugo that Netlify uses.
# The container starts without Hugo and without the theme submodule. Safe to re-run.
set -euo pipefail

[ "${CLAUDE_CODE_REMOTE:-}" = "true" ] || exit 0
cd "${CLAUDE_PROJECT_DIR:-$(git rev-parse --show-toplevel)}"

git submodule update --init --quiet

version="$(sed -n 's/.*HUGO_VERSION = "\(.*\)"/\1/p' netlify.toml)"
bin="$HOME/.local/bin"
mkdir -p "$bin"
if ! "$bin/hugo" version 2>/dev/null | grep -q "v$version"; then
  curl -fsSL "https://github.com/gohugoio/hugo/releases/download/v$version/hugo_${version}_Linux-64bit.tar.gz" \
    | tar xz -C "$bin" hugo
fi

if [ -n "${CLAUDE_ENV_FILE:-}" ]; then
  echo "export PATH=\"$bin:\$PATH\"" >> "$CLAUDE_ENV_FILE"
fi

# Build once, so a session never starts believing the site builds when it doesn't.
"$bin/hugo" --gc --minify -d "$(mktemp -d)" >/dev/null

echo "Ready: theme checked out and site builds with $("$bin/hugo" version | cut -d' ' -f2)."
