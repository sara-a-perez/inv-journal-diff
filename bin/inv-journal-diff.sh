#!/usr/bin/env sh
set -eu
target="${1:?missing digest path}"
tmp="$(mktemp "${target}.XXXXXX")"
trap 'rm -f "$tmp"' EXIT
grep -E '^\+.*(invoice|ERROR)' || true > "$tmp"
[ -f "$target" ] || : > "$target"
diff -u "$target" "$tmp" || true
mv "$tmp" "$target"