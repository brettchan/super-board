#!/usr/bin/env bash
# Build the public site into _site/ and serve it at http://127.0.0.1:8931
#   bash diagrams/serve.sh           build, then serve (Ctrl+C stops it)
#   bash diagrams/serve.sh --build   build only
# Runs the "assemble site" step taken from .github/workflows/pages.yml, so the local site
# always matches the published one.
set -euo pipefail
cd "$(dirname "$0")/.."
PORT=8931

step="$(awk '
  /- name: assemble site/ { found = 1; next }
  found && /run: \|/      { body = 1; next }
  body && /^      - /     { exit }
  body                    { sub(/^          /, ""); print }
' .github/workflows/pages.yml)"
if [ -z "$step" ]; then
  echo "serve.sh: no 'assemble site' step found in .github/workflows/pages.yml" >&2
  exit 1
fi

rm -rf _site
bash -euo pipefail -c "$step"
[ "${1:-}" = "--build" ] && exit 0

echo
echo "Open http://127.0.0.1:$PORT  (Ctrl+C stops the server)"
exec python3 -m http.server "$PORT" --bind 127.0.0.1 --directory _site
