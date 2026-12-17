"""Strict validation for the reviewed Phase 0 source manifest.

This validates provenance-record structure and crosswalk references only.
It does not assess mathematical correctness.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path
from typing import Any


TOP_LEVEL_KEYS = {
    "schema_version",
    "status",
    "review_date",
    "repository_snapshot",
    "sources",
    "crosswalk",
}
SOURCE_KEYS = {
    "id",
    "role",
    "title",
    "authors",
    "locator",
    "version",
    "source_status",
}


def validate_manifest(manifest: Any) -> list[str]:
    """Return validation errors; an empty list means the manifest is structurally valid."""
    errors: list[str] = []

    if not isinstance(manifest, dict):
        return ["manifest must be a JSON object"]

    missing = sorted(TOP_LEVEL_KEYS - manifest.keys())
    if missing:
        errors.append(f"missing top-level keys: {', '.join(missing)}")
        return errors

    if manifest["schema_version"] != 1:
        errors.append("schema_version must be 1")
    if manifest["status"] != "reviewed":
        errors.append("status must be 'reviewed'")
    if not isinstance(manifest["review_date"], str) or not manifest["review_date"]:
        errors.append("review_date must be a non-empty string")

    snapshot = manifest["repository_snapshot"]
    if not isinstance(snapshot, dict):
        errors.append("repository_snapshot must be an object")
    else:
        for key in ("repository", "branch", "tree_sha"):
            if not isinstance(snapshot.get(key), str) or not snapshot[key]:
                errors.append(f"repository_snapshot.{key} must be a non-empty string")

    sources = manifest["sources"]
    if not isinstance(sources, list) or not sources:
        errors.append("sources must be a non-empty list")
        return errors

    ids: set[str] = set()
    primary_count = 0
    for index, source in enumerate(sources):
        prefix = f"sources[{index}]"
        if not isinstance(source, dict):
            errors.append(f"{prefix} must be an object")
            continue
        absent = sorted(SOURCE_KEYS - source.keys())
        if absent:
            errors.append(f"{prefix} missing keys: {', '.join(absent)}")
            continue
        for key in ("id", "role", "title", "locator", "version", "source_status"):
            if not isinstance(source[key], str) or not source[key].strip():
                errors.append(f"{prefix}.{key} must be a non-empty string")
        source_id = source["id"]
        if isinstance(source_id, str):
            if source_id in ids:
                errors.append(f"duplicate source id: {source_id}")
            ids.add(source_id)
        if not isinstance(source["authors"], list) or not source["authors"]:
            errors.append(f"{prefix}.authors must be a non-empty list")
        if source["role"] == "primary":
            primary_count += 1
            local_copy = source.get("local_copy")
            if not isinstance(local_copy, dict):
                errors.append(f"{prefix}.local_copy must be present for the primary source")
            else:
                for key in ("path", "bytes", "git_blob_sha1"):
                    if key not in local_copy:
                        errors.append(f"{prefix}.local_copy missing {key}")
                if not isinstance(local_copy.get("bytes"), int) or local_copy.get("bytes", 0) <= 0:
                    errors.append(f"{prefix}.local_copy.bytes must be a positive integer")
                sha = local_copy.get("git_blob_sha1")
                if not isinstance(sha, str) or len(sha) != 40 or any(c not in "0123456789abcdef" for c in sha):
                    errors.append(f"{prefix}.local_copy.git_blob_sha1 must be a 40-character lowercase hex SHA-1")
                if source.get("pages") != 13:
                    errors.append("primary source pages must match the inspected 13-page target")
    if primary_count != 1:
        errors.append(f"exactly one primary source is required; found {primary_count}")

    crosswalk = manifest["crosswalk"]
    if not isinstance(crosswalk, list) or not crosswalk:
        errors.append("crosswalk must be a non-empty list")
    else:
        crosswalk_ids: set[str] = set()
        for index, item in enumerate(crosswalk):
            prefix = f"crosswalk[{index}]"
            if not isinstance(item, dict):
                errors.append(f"{prefix} must be an object")
                continue
            for key in ("id", "source_id", "locator"):
                if not isinstance(item.get(key), str) or not item[key].strip():
                    errors.append(f"{prefix}.{key} must be a non-empty string")
            item_id = item.get("id")
            if isinstance(item_id, str):
                if item_id in crosswalk_ids:
                    errors.append(f"duplicate crosswalk id: {item_id}")
                crosswalk_ids.add(item_id)
            if item.get("source_id") not in ids:
                errors.append(f"{prefix}.source_id references unknown source: {item.get('source_id')}")

    if not any(s.get("id") == "target-vixra-2412.0121-v1" for s in sources if isinstance(s, dict)):
        errors.append("target source viXra:2412.0121 v1 is missing")
    if not any(s.get("id") == "disambiguation-vixra-2412.0103" for s in sources if isinstance(s, dict)):
        errors.append("explicit disambiguation record for viXra:2412.0103 is missing")

    return errors


def main() -> int:
    path = Path(sys.argv[1]) if len(sys.argv) > 1 else Path("sources/source-manifest.json")
    try:
        manifest = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        print(f"ERROR: cannot read {path}: {exc}", file=sys.stderr)
        return 2

    errors = validate_manifest(manifest)
    if errors:
        for error in errors:
            print(f"ERROR: {error}", file=sys.stderr)
        return 1
    print(f"OK: {path} is structurally valid ({len(manifest['sources'])} sources; {len(manifest['crosswalk'])} crosswalk entries).")
    print("Scope: provenance structure only; no mathematical claim has been verified.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
