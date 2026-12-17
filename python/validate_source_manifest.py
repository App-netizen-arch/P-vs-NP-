"""Strict structural validation for the reviewed Phase 0 source manifest.

This validates the shape and internal consistency of provenance records.
It does not contact remote archives, verify arbitrary Git objects, or assess
mathematical correctness.
"""
from __future__ import annotations

import json
import re
import sys
from datetime import date
from pathlib import Path
from typing import Any
from urllib.parse import urlparse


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
SOURCE_ROLES = {"primary", "supporting_reference", "disambiguation"}
SHA1_RE = re.compile(r"^[0-9a-f]{40}$")


def _nonempty_string(value: Any) -> bool:
    return isinstance(value, str) and bool(value.strip())


def _valid_sha1(value: Any) -> bool:
    return isinstance(value, str) and SHA1_RE.fullmatch(value) is not None


def _valid_https_url(value: Any) -> bool:
    if not _nonempty_string(value):
        return False
    try:
        parsed = urlparse(value)
    except ValueError:
        return False
    return parsed.scheme == "https" and bool(parsed.netloc)


def _valid_iso_date(value: Any) -> bool:
    if not _nonempty_string(value):
        return False
    try:
        date.fromisoformat(value)
    except ValueError:
        return False
    return True


def validate_manifest(manifest: Any) -> list[str]:
    """Return validation errors; an empty list means the manifest is structurally valid."""
    errors: list[str] = []

    if not isinstance(manifest, dict):
        return ["manifest must be a JSON object"]

    missing = sorted(TOP_LEVEL_KEYS - manifest.keys())
    if missing:
        errors.append(f"missing top-level keys: {', '.join(missing)}")
        return errors

    if type(manifest["schema_version"]) is not int or manifest["schema_version"] != 1:
        errors.append("schema_version must be integer 1 (boolean values are not accepted)")
    if manifest["status"] != "reviewed":
        errors.append("status must be 'reviewed'")
    if not _valid_iso_date(manifest["review_date"]):
        errors.append("review_date must be a valid ISO date (YYYY-MM-DD)")

    snapshot = manifest["repository_snapshot"]
    if not isinstance(snapshot, dict):
        errors.append("repository_snapshot must be an object")
    else:
        for key in ("repository", "branch"):
            if not _nonempty_string(snapshot.get(key)):
                errors.append(f"repository_snapshot.{key} must be a non-empty string")
        for key in ("commit_sha", "tree_sha"):
            if not _valid_sha1(snapshot.get(key)):
                errors.append(
                    f"repository_snapshot.{key} must be a 40-character lowercase hex SHA-1"
                )

    sources = manifest["sources"]
    if not isinstance(sources, list) or not sources:
        errors.append("sources must be a non-empty list")
        return errors

    ids: set[str] = set()
    primary_count = 0
    source_by_id: dict[str, dict[str, Any]] = {}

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
            if not _nonempty_string(source.get(key)):
                errors.append(f"{prefix}.{key} must be a non-empty string")

        source_id = source.get("id")
        if isinstance(source_id, str) and source_id.strip():
            if source_id in ids:
                errors.append(f"duplicate source id: {source_id}")
            ids.add(source_id)
            source_by_id[source_id] = source

        role = source.get("role")
        if not isinstance(role, str) or role not in SOURCE_ROLES:
            errors.append(
                f"{prefix}.role must be one of: {', '.join(sorted(SOURCE_ROLES))}"
            )

        if not _valid_https_url(source.get("locator")):
            errors.append(f"{prefix}.locator must be an absolute HTTPS URL")

        authors = source.get("authors")
        if (
            not isinstance(authors, list)
            or not authors
            or any(not _nonempty_string(author) for author in authors)
        ):
            errors.append(
                f"{prefix}.authors must be a non-empty list of non-empty strings"
            )

        if role == "primary":
            primary_count += 1
            local_copy = source.get("local_copy")
            if not isinstance(local_copy, dict):
                errors.append(f"{prefix}.local_copy must be present for the primary source")
            else:
                if not _nonempty_string(local_copy.get("path")):
                    errors.append(f"{prefix}.local_copy.path must be a non-empty string")
                byte_count = local_copy.get("bytes")
                if type(byte_count) is not int or byte_count <= 0:
                    errors.append(f"{prefix}.local_copy.bytes must be a positive integer")
                if not _valid_sha1(local_copy.get("git_blob_sha1")):
                    errors.append(
                        f"{prefix}.local_copy.git_blob_sha1 must be a 40-character lowercase hex SHA-1"
                    )
            if type(source.get("pages")) is not int or source.get("pages") != 13:
                errors.append("primary source pages must match the inspected 13-page target")

    if primary_count != 1:
        errors.append(f"exactly one primary source is required; found {primary_count}")

    target = source_by_id.get("target-vixra-2412.0121-v1")
    if target is None or target.get("role") != "primary":
        errors.append("target source viXra:2412.0121 v1 must exist with role 'primary'")
    elif target.get("locator") != "https://vixra.org/abs/2412.0121":
        errors.append("target source must use the viXra:2412.0121 archive locator")

    disambiguation = source_by_id.get("disambiguation-vixra-2412.0103")
    if disambiguation is None or disambiguation.get("role") != "disambiguation":
        errors.append("viXra:2412.0103 must exist with role 'disambiguation'")
    elif disambiguation.get("locator") != "https://vixra.org/abs/2412.0103":
        errors.append("disambiguation source must use the viXra:2412.0103 archive locator")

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
                if not _nonempty_string(item.get(key)):
                    errors.append(f"{prefix}.{key} must be a non-empty string")
            item_id = item.get("id")
            if isinstance(item_id, str) and item_id.strip():
                if item_id in crosswalk_ids:
                    errors.append(f"duplicate crosswalk id: {item_id}")
                crosswalk_ids.add(item_id)
            source_id = item.get("source_id")
            if isinstance(source_id, str) and source_id.strip():
                if source_id not in ids:
                    errors.append(
                        f"{prefix}.source_id references unknown source: {source_id}"
                    )
            elif source_id is not None:
                errors.append(f"{prefix}.source_id must be a non-empty string")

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
    print(
        f"OK: {path} is structurally valid "
        f"({len(manifest['sources'])} sources; {len(manifest['crosswalk'])} crosswalk entries)."
    )
    print(
        "Scope: provenance structure only; no external records or mathematical claims have been verified."
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
