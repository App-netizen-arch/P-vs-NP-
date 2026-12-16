#!/usr/bin/env python3
"""Validate Phase 0 source metadata.

Offline structural check only: no URL fetching, document authentication,
PDF inspection, or validation of mathematical claims.
"""
from __future__ import annotations

import json
import sys
from pathlib import Path
from urllib.parse import urlparse

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / "sources" / "source-manifest.json"
REQUIRED_FIELDS = {"id", "title", "author", "date", "type", "url", "role", "status"}
REQUIRED_IDS = {f"S{i:02d}" for i in range(1, 9)}


def validate() -> list[str]:
    errors: list[str] = []
    data = json.loads(MANIFEST.read_text(encoding="utf-8"))
    records = data.get("sources")

    if not isinstance(records, list):
        return ["'sources' must be a JSON array"]

    seen: set[str] = set()
    for index, record in enumerate(records):
        prefix = f"sources[{index}]"
        if not isinstance(record, dict):
            errors.append(f"{prefix} must be an object")
            continue

        missing = REQUIRED_FIELDS - record.keys()
        if missing:
            errors.append(f"{prefix} missing fields: {sorted(missing)}")
            continue

        source_id = record["id"]
        if source_id in seen:
            errors.append(f"duplicate source id: {source_id}")
        seen.add(source_id)

        for field in ("title", "author", "date", "type", "url", "role", "status"):
            if not isinstance(record[field], str) or not record[field].strip():
                errors.append(f"{prefix}.{field} must be a non-empty string")

        parsed = urlparse(record["url"])
        if parsed.scheme not in {"http", "https"} or not parsed.netloc:
            errors.append(f"{prefix}.url is not an absolute HTTP(S) URL")

    missing_ids = REQUIRED_IDS - seen
    if missing_ids:
        errors.append(f"missing required source IDs: {sorted(missing_ids)}")

    if len(records) != len(REQUIRED_IDS):
        errors.append(f"expected {len(REQUIRED_IDS)} source records, found {len(records)}")

    return errors


if __name__ == "__main__":
    problems = validate()
    if problems:
        print("SOURCE MANIFEST: FAIL")
        for problem in problems:
            print(f"- {problem}")
        sys.exit(1)
    print("SOURCE MANIFEST: PASS")
    print("Structural metadata checks passed; source contents and URLs were not fetched.")
