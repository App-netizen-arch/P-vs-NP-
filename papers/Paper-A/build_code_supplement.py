#!/usr/bin/env python3
"""Verify and package the source-code artifacts cited by Paper-A."""
from __future__ import annotations
import argparse
import hashlib
import json
import re
import sys
from pathlib import Path, PurePosixPath
from zipfile import ZIP_DEFLATED, ZipFile, ZipInfo

REPO_ROOT = Path(__file__).resolve().parents[2]
DEFAULT_MANIFEST = REPO_ROOT / "papers" / "Paper-A" / "code-manifest.json"
DEFAULT_OUTPUT = REPO_ROOT / "papers" / "Paper-A" / "Paper-A-Code-Supplement.zip"
SHA1_PATTERN = re.compile(r"^[0-9a-f]{40}$")


def git_blob_sha1(data: bytes) -> str:
    """Return the SHA-1 object ID Git assigns to a blob containing data."""
    header = b"blob " + str(len(data)).encode("ascii") + bytes([0])
    return hashlib.sha1(header + data).hexdigest()


def checked_repo_path(relative_path: str) -> Path:
    """Resolve a manifest path while rejecting absolute paths and traversal."""
    candidate = PurePosixPath(relative_path)
    if candidate.is_absolute() or not candidate.parts or ".." in candidate.parts:
        raise ValueError(f"unsafe repository-relative path: {relative_path!r}")
    resolved = (REPO_ROOT / Path(*candidate.parts)).resolve()
    try:
        resolved.relative_to(REPO_ROOT)
    except ValueError as exc:
        raise ValueError(f"path escapes repository root: {relative_path!r}") from exc
    return resolved


def read_and_validate_manifest(path: Path) -> tuple[dict, list[tuple[str, bytes]]]:
    try:
        manifest = json.loads(path.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        raise ValueError(f"cannot read code manifest {path}: {exc}") from exc
    if not isinstance(manifest, dict) or manifest.get("schema_version") != 1:
        raise ValueError("code manifest must be a schema_version 1 JSON object")
    if not SHA1_PATTERN.fullmatch(str(manifest.get("source_revision", ""))):
        raise ValueError("source_revision must be a full 40-character commit SHA")
    entries = manifest.get("files")
    if not isinstance(entries, list) or not entries:
        raise ValueError("manifest files must be a non-empty array")
    seen: set[str] = set()
    verified: list[tuple[str, bytes]] = []
    for index, entry in enumerate(entries):
        if not isinstance(entry, dict):
            raise ValueError(f"files[{index}] must be an object")
        rel, expected = entry.get("path"), entry.get("git_blob_sha1")
        if not isinstance(rel, str) or not rel:
            raise ValueError(f"files[{index}].path must be a non-empty string")
        if rel in seen:
            raise ValueError(f"duplicate path in manifest: {rel}")
        seen.add(rel)
        if not isinstance(expected, str) or not SHA1_PATTERN.fullmatch(expected):
            raise ValueError(f"files[{index}].git_blob_sha1 is not a full SHA-1")
        source_path = checked_repo_path(rel)
        if not source_path.is_file():
            raise ValueError(f"manifest source file does not exist: {rel}")
        data = source_path.read_bytes()
        actual = git_blob_sha1(data)
        if actual != expected:
            raise ValueError(f"Git blob mismatch for {rel}: expected {expected}, got {actual}")
        verified.append((rel, data))
    return manifest, verified


def write_deterministic(archive: ZipFile, name: str, data: bytes) -> None:
    info = ZipInfo(name, date_time=(1980, 1, 1, 0, 0, 0))
    info.compress_type = ZIP_DEFLATED
    info.create_system = 3
    info.external_attr = 0o100644 << 16
    archive.writestr(info, data, compress_type=ZIP_DEFLATED, compresslevel=9)


def build_archive(manifest_path: Path, output_path: Path) -> int:
    manifest, verified = read_and_validate_manifest(manifest_path)
    instructions = REPO_ROOT / "papers" / "Paper-A" / "CODE_SUPPLEMENT_README.md"
    if not instructions.is_file():
        raise ValueError(f"missing supplement instructions: {instructions}")
    output_path.parent.mkdir(parents=True, exist_ok=True)
    prefix = "Paper-A-Code-Supplement"
    with ZipFile(output_path, "w", compression=ZIP_DEFLATED, compresslevel=9) as archive:
        write_deterministic(archive, f"{prefix}/code-manifest.json", manifest_path.read_bytes())
        write_deterministic(archive, f"{prefix}/CODE_SUPPLEMENT_README.md", instructions.read_bytes())
        for rel, data in sorted(verified):
            write_deterministic(archive, f"{prefix}/{rel}", data)
    print(f"OK: verified and packaged {len(verified)} source files from {manifest['source_revision']}")
    print(f"Archive: {output_path}")
    return len(verified)


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--manifest", type=Path, default=DEFAULT_MANIFEST)
    parser.add_argument("--output", type=Path, default=DEFAULT_OUTPUT)
    args = parser.parse_args()
    manifest_path = args.manifest if args.manifest.is_absolute() else REPO_ROOT / args.manifest
    output_path = args.output if args.output.is_absolute() else REPO_ROOT / args.output
    try:
        build_archive(manifest_path, output_path)
    except (OSError, ValueError) as exc:
        print(f"ERROR: {exc}", file=sys.stderr)
        return 1
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
