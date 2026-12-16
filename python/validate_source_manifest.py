#!/usr/bin/env python3
"""Validate the Phase 0 source manifest without making network requests.

This is a structural/provenance check. It does not prove that a URL remains
online, that a PDF is identical to another copy, or that any mathematical
statement in a source is correct.
"""
from __future__ import annotations

import json
import sys
from datetime import date
from pathlib import Path
from urllib.parse import urlparse
from typing import Any

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / "sources" / "source-manifest.json"
REQUIRED_FIELDS = {"id", "title", "author", "date", "type", "url", "role", "status", "page_count"}
REQUIRED_IDS = {f"S{i:02d}" for i in range(1, 9)}


def _is_nonempty_string(value: Any) -> bool:
    return isinstance(value, str) and bool(value.strip())


def _valid_http_url(value: Any) -> bool:
    if not _is_nonempty_string(value):
        return False
    parsed = urlparse(value)
    return parsed.scheme in {"http", "https"} and bool(parsed.netloc)


def validate_data(data: Any) -> list[str]:
    """Return all structural errors found in a decoded manifest object."""
    errors: list[str] = []
    if not isinstance(data, dict):
        return ["manifest root must be a JSON object"]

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
        if not _is_nonempty_string(source_id):
            errors.append(f"{prefix}.id must be a non-empty string")
        elif source_id in seen:
            errors.append(f"duplicate source id: {source_id}")
        else:
            seen.add(source_id)

        for field in ("title", "author", "date", "type", "url", "role", "status"):
            if not _is_nonempty_string(record[field]):
                errors.append(f"{prefix}.{field} must be a non-empty string")

        if _is_nonempty_string(record["date"]):
            try:
                date.fromisoformat(record["date"])
            except ValueError:
                errors.append(f"{prefix}.date must be an ISO YYYY-MM-DD date")

        if not _valid_http_url(record["url"]):
            errors.append(f"{prefix}.url must be an absolute HTTP(S) URL")
        if "pdf_url" in record and not _valid_http_url(record["pdf_url"]):
            errors.append(f"{prefix}.pdf_url must be an absolute HTTP(S) URL")

        page_count = record["page_count"]
        if isinstance(page_count, bool) or not isinstance(page_count, int) or page_count <= 0:
            errors.append(f"{prefix}.page_count must be a positive integer")

        if "submission_date" in record:
            try:
                date.fromisoformat(record["submission_date"])
            except (TypeError, ValueError):
                errors.append(f"{prefix}.submission_date must be an ISO YYYY-MM-DD date")

        for optional_text in ("doi", "identifier", "license", "retrieval"):
            if optional_text in record and not _is_nonempty_string(record[optional_text]):
                errors.append(f"{prefix}.{optional_text} must be a non-empty string when present")

    missing_ids = REQUIRED_IDS - seen
    unexpected_ids = seen - REQUIRED_IDS
    if missing_ids:
        errors.append(f"missing required source IDs: {sorted(missing_ids)}")
    if unexpected_ids:
        errors.append(f"unexpected source IDs: {sorted(unexpected_ids)}")
    if len(records) != len(REQUIRED_IDS):
        errors.append(f"expected {len(REQUIRED_IDS)} source records, found {len(records)}")

    return errors


def validate() -> list[str]:
    try:
        data = json.loads(MANIFEST.read_text(encoding="utf-8"))
    except FileNotFoundError:
        return [f"manifest not found: {MANIFEST}"]
    except json.JSONDecodeError as exc:
        return [f"invalid JSON in {MANIFEST}: {exc}"]
    return validate_data(data)


if __name__ == "__main__":
    problems = validate()
    if problems:
        print("SOURCE MANIFEST: FAIL")
        for problem in problems:
            print(f"- {problem}")
        sys.exit(1)
    print("SOURCE MANIFEST: PASS")
    print("Eight source records passed offline structural checks; online status/content was not tested.")