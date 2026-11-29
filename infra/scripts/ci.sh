#!/usr/bin/env bash
set -euo pipefail
ROOT="${CI_PROJECT_DIR:-$(git rev-parse --show-toplevel)}"
cd "$ROOT"
"$ROOT/infra/scripts/ci/validate-repo.sh" --root "$ROOT"
"$ROOT/infra/scripts/ci/check-size.sh" --root "$ROOT"
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
cc -Wall -Wextra -o "$tmp/hello" src/hello.s
out="$("$tmp/hello")"
[[ "$out" == "hello from assembly" ]] || { echo "unexpected output: $out" >&2; exit 1; }
for f in infra/scripts/*.sh; do bash -n "$f"; done
echo "assembly checks ok"
