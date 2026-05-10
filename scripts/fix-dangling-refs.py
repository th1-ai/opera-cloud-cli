#!/usr/bin/env python3
"""Fix dangling $refs in OpenAPI 3 specs.

Oracle's specs reference schemas across files (e.g. blkasync.json refs
#/components/schemas/block which lives in blk.json). swagger2openapi can't
resolve cross-file refs and emits the spec with dangling refs that
printing-press refuses to load even with --lenient.

This script walks each spec and, for every $ref pointing to a missing
schema in #/components/schemas, adds an empty stub at that location. The
schema becomes "any object" — generated code loses some type fidelity but
the CLI generates and compiles. Acceptable trade-off given that auth/test
is deferred and these are mostly cross-domain refs to siblings the user
can address with `printing-press regen-merge` later.

Idempotent: stubs are only inserted for missing keys.

Usage:
    scripts/fix-dangling-refs.py [.openapi3]
"""
from __future__ import annotations

import json
import sys
from pathlib import Path


def find_refs(node, out: set[str]):
    if isinstance(node, dict):
        for k, v in node.items():
            if k == "$ref" and isinstance(v, str):
                out.add(v)
            else:
                find_refs(v, out)
    elif isinstance(node, list):
        for x in node:
            find_refs(x, out)


def fix_spec(path: Path) -> tuple[int, int]:
    """Returns (broken_refs_found, stubs_inserted)."""
    spec = json.loads(path.read_text())
    schemas = spec.setdefault("components", {}).setdefault("schemas", {})

    refs: set[str] = set()
    find_refs(spec, refs)

    broken = []
    for ref in refs:
        if not ref.startswith("#/components/schemas/"):
            continue
        name = ref.split("/")[-1]
        if name not in schemas:
            broken.append(name)

    if not broken:
        return (0, 0)

    for name in broken:
        schemas[name] = {"description": f"Stub for missing cross-file ref. Original: {name}"}

    path.write_text(json.dumps(spec, indent=2))
    return (len(broken), len(broken))


def main():
    root = Path(sys.argv[1] if len(sys.argv) > 1 else ".openapi3")
    if not root.exists():
        print(f"error: {root} does not exist", file=sys.stderr)
        sys.exit(2)

    total_broken = 0
    total_files = 0
    affected_files = 0
    for spec_path in sorted(root.rglob("*.json")):
        total_files += 1
        broken, stubs = fix_spec(spec_path)
        if broken:
            affected_files += 1
            total_broken += broken
            rel = spec_path.relative_to(root)
            print(f"  {rel}: stubbed {broken} missing schema(s)")

    print(f"done. {affected_files}/{total_files} files needed fixes; {total_broken} stubs inserted.")


if __name__ == "__main__":
    main()
