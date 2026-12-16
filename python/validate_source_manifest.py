#!/usr/bin/env python3
"""Offline validation of Phase 0 source metadata against the reviewed baseline."""
from __future__ import annotations

import json
import re
import sys
from datetime import date
from ipaddress import ip_address
from pathlib import Path
from typing import Any
from urllib.parse import urlsplit

ROOT = Path(__file__).resolve().parents[1]
MANIFEST = ROOT / "sources" / "source-manifest.json"
EXPECTED_SCHEMA_VERSION = "1.1"
EXPECTED_PROJECT = "P-vs-NP-"
EXPECTED_SOURCE_ORDER = tuple(f"S{i:02d}" for i in range(1, 9))
EXPECTED_PAGE_COUNTS = {
    "S01": 7, "S02": 7, "S03": 6, "S04": 7,
    "S05": 5, "S06": 13, "S07": 24, "S08": 33,
}
EXPECTED_SOURCE_DATES = {
    "S01": "2022-11-15", "S02": "2023-03-07", "S03": "2024-09-07",
    "S04": "2024-10-19", "S05": "2024-12-01", "S06": "2024-12-19",
    "S07": "2024-12-17", "S08": "2026-06-25",
}
EXPECTED_SUBMISSION_DATES = {"S06": "2024-12-20"}
EXPECTED_SOURCE_FIELDS = {
    "S01": {"title":"On the Theory of Problems and Their Solution Spaces","author":"Theophilus Agama","type":"preprint","url":"https://www.scienceopen.com/hosted-document?doi=10.14293/111.000/000051.v1","pdf_url":"https://www.scienceopen.com/document_file/bdd67e97-0150-4050-8b0a-03e256372ebc/ScienceOpenPreprint/logic%20theory.pdf","doi":"10.14293/111.000/000051.v1"},
    "S02": {"title":"On the Topology of Problems and Their Solutions","author":"Theophilus Agama","type":"preprint","url":"https://www.scienceopen.com/hosted-document?doi=10.14293/111.000/000058.v1","pdf_url":"https://www.scienceopen.com/document_file/614ed3ab-a585-45d4-8e26-970e7c23be05/ScienceOpenPreprint/problem%20topology.pdf","doi":"10.14293/111.000/000058.v1"},
    "S03": {"title":"On the Time Complexity of Problem and Solution Spaces","author":"Theophilus Agama","type":"preprint","url":"https://mail.vixra.org/pdf/2409.0036v1.pdf","identifier":"viXra:2409.0036v1"},
    "S04": {"title":"Analysis on the Topology of Problem Spaces","author":"Theophilus Agama","type":"preprint","url":"https://www.vixra.org/pdf/2410.0112v1.pdf","identifier":"viXra:2410.0112v1"},
    "S05": {"title":"On Maps Between Problem and Solution Spaces","author":"Theophilus Agama","type":"preprint","url":"https://www.vixra.org/pdf/2412.0001v1.pdf","identifier":"viXra:2412.0001v1"},
    "S06": {"title":"A Progress on the P vs NP Problem","author":"Theophilus Agama","type":"target preprint","url":"https://mail.vixra.org/pdf/2412.0121v1.pdf","identifier":"viXra:2412.0121v1"},
    "S07": {"title":"Problem Theory","author":"Theophilus Agama","type":"consolidated preprint","url":"https://www.vixra.org/pdf/2412.0103v1.pdf","identifier":"viXra:2412.0103v1"},
    "S08": {"title":"Problem Theory and Application to the P vs NP Problem","author":"Theophilus Agama","type":"revised consolidated manuscript","url":"https://www.vixra.org/pdf/2412.0103v2.pdf","identifier":"viXra:2412.0103v2"},
}
EXPECTED_S08_RELATED_RECORD = {
    "platform":"Academia.edu","title":"Problem Theory and Application to the P vs NP Problem",
    "doi":"10.13140/RG.2.2.35010.34244","date":"2026-04-10","page_count":34,
    "url":"https://www.academia.edu/165595257/PROBLEM_THEORY_AND_APPLICATION_TO_THE_P_VS_NP_PROBLEM",
    "relationship":"Related hosted record; version and binary identity with the viXra v2 PDF are not established",
}
REQUIRED_TOP_LEVEL_FIELDS = {"schema_version","project","verified_on","sources"}
REQUIRED_FIELDS = {"id","title","author","date","type","url","role","status","page_count"}
REQUIRED_RELATED_FIELDS = {"platform","title","doi","date","page_count","url","relationship"}
DATE_PATTERN = re.compile(r"\A\d{4}-\d{2}-\d{2}\Z")
HOST_LABEL = re.compile(r"\A[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?\Z", re.IGNORECASE)


def _nonempty(value: Any) -> bool:
    return isinstance(value, str) and bool(value.strip())


def _valid_date(value: Any) -> bool:
    if not _nonempty(value) or not DATE_PATTERN.fullmatch(value):
        return False
    try:
        date.fromisoformat(value)
    except ValueError:
        return False
    return True


def _valid_host(host: str) -> bool:
    if not host or any(ch.isspace() for ch in host):
        return False
    try:
        ip_address(host)
        return True
    except ValueError:
        pass
    if len(host) > 253 or "." not in host:
        return False
    return all(HOST_LABEL.fullmatch(label) for label in host.rstrip(".").split("."))


def _valid_http_url(value: Any) -> bool:
    if not _nonempty(value):
        return False
    try:
        parsed = urlsplit(value)
        port = parsed.port
    except ValueError:
        return False
    if parsed.scheme.lower() not in {"http", "https"} or not parsed.hostname:
        return False
    if not _valid_host(parsed.hostname):
        return False
    if parsed.username is not None or parsed.password is not None:
        return False
    return port is None or 1 <= port <= 65535


def _validate_related(records: Any, prefix: str) -> list[str]:
    errors: list[str] = []
    if not isinstance(records, list):
        return [f"{prefix} must be an array when present"]
    for index, item in enumerate(records):
        p = f"{prefix}[{index}]"
        if not isinstance(item, dict):
            errors.append(f"{p} must be an object")
            continue
        missing = REQUIRED_RELATED_FIELDS - item.keys()
        if missing:
            errors.append(f"{p} missing fields: {sorted(missing)}")
        for field in ("platform","title","doi","relationship"):
            if not _nonempty(item.get(field)):
                errors.append(f"{p}.{field} must be a non-empty string")
        if not _valid_date(item.get("date")):
            errors.append(f"{p}.date must be a real YYYY-MM-DD date")
        if not _valid_http_url(item.get("url")):
            errors.append(f"{p}.url must be an absolute HTTP(S) URL with a valid host")
        count = item.get("page_count")
        if isinstance(count, bool) or not isinstance(count, int) or count <= 0:
            errors.append(f"{p}.page_count must be a positive integer")
    return errors


def validate_data(data: Any) -> list[str]:
    errors: list[str] = []
    if not isinstance(data, dict):
        return ["manifest root must be a JSON object"]
    missing_top = REQUIRED_TOP_LEVEL_FIELDS - data.keys()
    if missing_top:
        errors.append(f"manifest missing top-level fields: {sorted(missing_top)}")
    if data.get("schema_version") != EXPECTED_SCHEMA_VERSION:
        errors.append(f"schema_version must be {EXPECTED_SCHEMA_VERSION!r}")
    if data.get("project") != EXPECTED_PROJECT:
        errors.append(f"project must be {EXPECTED_PROJECT!r}")
    if not _valid_date(data.get("verified_on")):
        errors.append("verified_on must be a real YYYY-MM-DD date")
    records = data.get("sources")
    if not isinstance(records, list):
        errors.append("'sources' must be a JSON array")
        return errors

    seen: set[str] = set()
    order: list[str] = []
    for index, record in enumerate(records):
        p = f"sources[{index}]"
        if not isinstance(record, dict):
            errors.append(f"{p} must be an object")
            continue
        missing = REQUIRED_FIELDS - record.keys()
        if missing:
            errors.append(f"{p} missing fields: {sorted(missing)}")
        sid = record.get("id")
        if isinstance(sid, str) and sid in EXPECTED_SOURCE_FIELDS:
            for field, expected in EXPECTED_SOURCE_FIELDS[sid].items():
                if record.get(field) != expected:
                    errors.append(f"{p}.{field} for {sid} must match reviewed baseline {expected!r}")
        if not _nonempty(sid):
            errors.append(f"{p}.id must be a non-empty string")
        else:
            order.append(sid)
            if sid in seen:
                errors.append(f"duplicate source id: {sid}")
            seen.add(sid)
        for field in ("title","author","date","type","url","role","status"):
            if not _nonempty(record.get(field)):
                errors.append(f"{p}.{field} must be a non-empty string")
        src_date = record.get("date")
        if not _valid_date(src_date):
            errors.append(f"{p}.date must be a real YYYY-MM-DD date")
        elif isinstance(sid, str) and sid in EXPECTED_SOURCE_DATES and src_date != EXPECTED_SOURCE_DATES[sid]:
            errors.append(f"{p}.date for {sid} must match reviewed baseline {EXPECTED_SOURCE_DATES[sid]}")
        if not _valid_http_url(record.get("url")):
            errors.append(f"{p}.url must be an absolute HTTP(S) URL with a valid host")
        if "pdf_url" in record and not _valid_http_url(record["pdf_url"]):
            errors.append(f"{p}.pdf_url must be an absolute HTTP(S) URL with a valid host")
        count = record.get("page_count")
        if isinstance(count, bool) or not isinstance(count, int) or count <= 0:
            errors.append(f"{p}.page_count must be a positive integer")
        elif isinstance(sid, str) and sid in EXPECTED_PAGE_COUNTS and count != EXPECTED_PAGE_COUNTS[sid]:
            errors.append(f"{p}.page_count for {sid} must match reviewed PDF baseline {EXPECTED_PAGE_COUNTS[sid]}")
        if "submission_date" in record:
            val = record.get("submission_date")
            if not _valid_date(val):
                errors.append(f"{p}.submission_date must be a real YYYY-MM-DD date")
            elif sid in EXPECTED_SUBMISSION_DATES and val != EXPECTED_SUBMISSION_DATES[sid]:
                errors.append(f"{p}.submission_date for {sid} must be {EXPECTED_SUBMISSION_DATES[sid]}")
        for field in ("doi","identifier","license","retrieval","record_notes"):
            if field in record and not _nonempty(record[field]):
                errors.append(f"{p}.{field} must be a non-empty string when present")
        if "related_records" in record:
            errors.extend(_validate_related(record["related_records"], f"{p}.related_records"))
            if sid == "S08" and record["related_records"] != [EXPECTED_S08_RELATED_RECORD]:
                errors.append("sources[S08].related_records must preserve the reviewed Academia record separately")
        elif sid == "S08":
            errors.append("sources[S08].related_records must preserve the separate Academia record")

    if set(EXPECTED_SOURCE_ORDER) - seen:
        errors.append(f"missing required source IDs: {sorted(set(EXPECTED_SOURCE_ORDER) - seen)}")
    if seen - set(EXPECTED_SOURCE_ORDER):
        errors.append(f"unexpected source IDs: {sorted(seen - set(EXPECTED_SOURCE_ORDER))}")
    if len(records) != len(EXPECTED_SOURCE_ORDER):
        errors.append(f"expected 8 source records, found {len(records)}")
    if tuple(order) != EXPECTED_SOURCE_ORDER:
        errors.append("source records must appear in canonical order " + ", ".join(EXPECTED_SOURCE_ORDER))
    return errors


def validate() -> list[str]:
    try:
        data = json.loads(MANIFEST.read_text(encoding="utf-8"))
    except FileNotFoundError:
        return [f"manifest not found: {MANIFEST}"]
    except OSError as exc:
        return [f"could not read manifest {MANIFEST}: {exc}"]
    except json.JSONDecodeError as exc:
        return [f"invalid JSON in {MANIFEST}: {exc}"]
    return validate_data(data)


if __name__ == "__main__":
    errors = validate()
    if errors:
        print("SOURCE MANIFEST: FAIL")
        for error in errors:
            print(f"- {error}")
        sys.exit(1)
    print("SOURCE MANIFEST: PASS")
    print("Eight records passed offline structure and reviewed-baseline checks.")
    print("No URL availability, PDF-byte, or mathematical-content verification is implied.")
