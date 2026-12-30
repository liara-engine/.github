#!/usr/bin/env python3
"""Check that every version release-please tracks is recorded in manifest.json.

release-please writes the version it is about to tag into ``.release-please-manifest.json``. The
matching row in ``manifest.json``, which says what that version is built against, is written by
hand, so a release can ship without it. This check fails when one is missing.

Two places are compared:

* the package given by --package, against the top-level ``versions``;
* every entry of ``artifacts`` that declares ``release_please_package``, against its own
  ``versions``. A repository releasing several things (``liara`` and its launcher and framework) is
  therefore covered without its workflow having to list them.

A release-please package that no artifact claims is reported and does not fail: ``schemas`` in
``liara`` has no compatibility to record.

Usage::

    manifest_versions.py --repo-dir .
    manifest_versions.py --repo-dir . --package .

The report goes to stdout as Markdown. Exit code 1 when a version is missing, 0 otherwise.
"""

from __future__ import annotations

import argparse
import json
import sys
from pathlib import Path


def check(manifest: dict, released: dict[str, str], package: str) -> tuple[list[str], bool]:
    """Return the report lines, and whether every tracked version is recorded."""
    targets = [(package, "versions", manifest.get("versions", {}))]
    for name, artifact in manifest.get("artifacts", {}).items():
        key = artifact.get("release_please_package")
        if key is not None:
            targets.append((key, f"artifacts.{name}.versions", artifact.get("versions", {})))

    lines: list[str] = []
    ok = True
    for key, location, versions in targets:
        version = released.get(key)
        if version is None:
            ok = False
            lines.append(f"- **ERROR**: `{location}` tracks the package `{key}`, "
                         "which is not in `.release-please-manifest.json`")
        elif version not in versions:
            ok = False
            lines.append(f"- **ERROR**: `{key}` is at {version}, which is missing from `{location}` "
                         "in `manifest.json`")
        else:
            lines.append(f"- `{key}` {version} is recorded in `{location}`")

    tracked = {key for key, _, _ in targets}
    lines += [f"- `{key}` {version} is not tracked by `manifest.json`"
              for key, version in released.items() if key not in tracked]
    return lines, ok


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    parser.add_argument("--repo-dir", type=Path, default=Path("."))
    parser.add_argument("--package", default=".", help="release-please package the top-level versions belong to")
    args = parser.parse_args()

    manifest_path = args.repo_dir / "manifest.json"
    released_path = args.repo_dir / ".release-please-manifest.json"

    print("## Version Validation Results\n")
    if not manifest_path.is_file() or not released_path.is_file():
        print("No `manifest.json` or `.release-please-manifest.json` found, skipping version validation.")
        return 0

    lines, ok = check(json.loads(manifest_path.read_text(encoding="utf-8")),
                      json.loads(released_path.read_text(encoding="utf-8")),
                      args.package)
    print("\n".join(lines))
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
