#!/usr/bin/env bash
# Convert Oracle's Swagger 2.0 specs to OpenAPI 3.0 in-place under .openapi3/.
#
# WHY: Oracle ships every spec as Swagger 2.0. printing-press v4.2.2 hangs at
# 99% CPU when handed Swagger 2 specs. Conversion via swagger2openapi (npm)
# produces 3.0 specs that printing-press parses cleanly.
#
# Usage:
#   scripts/convert-specs.sh             # convert all specs
#   scripts/convert-specs.sh property    # convert one subdir
#
# Idempotent: skips files whose target is newer than source.

set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SRC="$REPO_ROOT/vendor/hospitality-api-docs/rest-api-specs"
DST="$REPO_ROOT/.openapi3"

SUBDIRS=()
if [[ $# -eq 0 ]]; then
  SUBDIRS=(property distribution nor1)
else
  SUBDIRS=("$@")
fi

NPX="$(command -v npx)"
if [[ -z "$NPX" ]]; then
  echo "npx not found — install Node.js" >&2
  exit 1
fi

convert_one() {
  local src="$1" dst="$2"
  if [[ -f "$dst" && "$dst" -nt "$src" ]]; then
    return 0
  fi
  mkdir -p "$(dirname "$dst")"
  echo "  $src → $dst"
  # --warnOnly: don't throw on unresolved $refs (Oracle's specs have cross-file refs
  #   that swagger2openapi can't resolve with single-file input).
  # --patch: auto-fix small spec errors (also common in Oracle specs).
  if ! "$NPX" -y swagger2openapi --warnOnly --patch --outfile "$dst" "$src" >/dev/null 2>&1; then
    echo "  WARNING: conversion failed for $src — skipping" >&2
    rm -f "$dst"
    return 0
  fi
}

for sub in "${SUBDIRS[@]}"; do
  echo "==> $sub"
  if [[ ! -d "$SRC/$sub" ]]; then
    echo "  no such subdir: $SRC/$sub" >&2; exit 2
  fi
  while IFS= read -r -d '' f; do
    rel="${f#$SRC/$sub/}"
    convert_one "$f" "$DST/$sub/$rel"
  done < <(find "$SRC/$sub" -maxdepth 1 -name '*.json' -type f -print0)
done

echo "done. converted specs at: $DST"

# Post-process: stub out dangling cross-file $refs (e.g. blkasync.json → block).
# printing-press refuses specs with unresolved internal refs even with --lenient.
echo "==> post-processing: stubbing dangling refs"
python3 "$REPO_ROOT/scripts/fix-dangling-refs.py" "$DST"
