"""Regression tests for the Paper-A source-code supplement builder.

These tests cover packaging integrity only. Mathematical claims remain tested by
the pinned Phase 0–2 Isabelle theories and Python research test suite.
"""
from __future__ import annotations

import importlib.util
import json
import tempfile
import unittest
from pathlib import Path
from unittest.mock import patch
from zipfile import ZipFile

MODULE_PATH = Path(__file__).resolve().parents[1] / "build_code_supplement.py"
SPEC = importlib.util.spec_from_file_location("paper_a_supplement", MODULE_PATH)
assert SPEC is not None and SPEC.loader is not None
supplement = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(supplement)


class SupplementBuilderTests(unittest.TestCase):
    def setUp(self) -> None:
        self.temp = tempfile.TemporaryDirectory()
        self.root = Path(self.temp.name)
        self.repo_patch = patch.object(supplement, "REPO_ROOT", self.root)
        self.repo_patch.start()

    def tearDown(self) -> None:
        self.repo_patch.stop()
        self.temp.cleanup()

    def write_source(self, relative: str, data: bytes) -> Path:
        path = self.root / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_bytes(data)
        return path

    def write_manifest(self, entries: list[dict], **overrides: object) -> Path:
        manifest = {
            "schema_version": 1,
            "paper": "Paper-A",
            "paper_draft": "0.2",
            "source_revision": "a" * 40,
            "files": entries,
        }
        manifest.update(overrides)
        path = self.root / "manifest.json"
        path.write_text(json.dumps(manifest), encoding="utf-8")
        return path

    def entry(self, relative: str, data: bytes) -> dict:
        return {
            "phase": "test",
            "role": "fixture",
            "path": relative,
            "git_blob_sha1": supplement.git_blob_sha1(data),
        }

    def test_git_blob_hash_uses_git_object_header(self) -> None:
        self.assertEqual(
            supplement.git_blob_sha1(b""),
            "e69de29bb2d1d6434b8b29ae775ad8c2e48c5391",
        )

    def test_checked_repo_path_accepts_repository_relative_file(self) -> None:
        self.write_source("src/example.txt", b"ok")
        self.assertEqual(
            supplement.checked_repo_path("src/example.txt"),
            self.root / "src" / "example.txt",
        )

    def test_checked_repo_path_rejects_absolute_and_traversal_paths(self) -> None:
        for unsafe in ("/etc/passwd", "../outside.txt", "src/../../outside.txt"):
            with self.subTest(path=unsafe), self.assertRaises(ValueError):
                supplement.checked_repo_path(unsafe)

    def test_checked_repo_path_rejects_symlink_escape(self) -> None:
        outside = Path(self.temp.name).parent / "paper-a-outside-test.txt"
        outside.write_text("outside", encoding="utf-8")
        link = self.root / "escape"
        try:
            link.symlink_to(outside)
            with self.assertRaises(ValueError):
                supplement.checked_repo_path("escape")
        finally:
            outside.unlink(missing_ok=True)

    def test_valid_manifest_verifies_exact_git_blob(self) -> None:
        payload = b"paper-a source"
        self.write_source("src/model.py", payload)
        manifest_path = self.write_manifest([self.entry("src/model.py", payload)])
        manifest, verified = supplement.read_and_validate_manifest(manifest_path)
        self.assertEqual(manifest["paper"], "Paper-A")
        self.assertEqual(verified, [("src/model.py", payload)])

    def test_manifest_rejects_duplicate_paths(self) -> None:
        payload = b"same"
        self.write_source("src/model.py", payload)
        item = self.entry("src/model.py", payload)
        manifest_path = self.write_manifest([item, item])
        with self.assertRaisesRegex(ValueError, "duplicate path"):
            supplement.read_and_validate_manifest(manifest_path)

    def test_manifest_rejects_modified_source(self) -> None:
        self.write_source("src/model.py", b"modified")
        item = self.entry("src/model.py", b"original")
        manifest_path = self.write_manifest([item])
        with self.assertRaisesRegex(ValueError, "Git blob mismatch"):
            supplement.read_and_validate_manifest(manifest_path)

    def test_manifest_rejects_path_traversal_before_reading(self) -> None:
        manifest_path = self.write_manifest([{
            "path": "../outside",
            "git_blob_sha1": "0" * 40,
        }])
        with self.assertRaisesRegex(ValueError, "unsafe repository-relative path"):
            supplement.read_and_validate_manifest(manifest_path)

    def test_manifest_rejects_invalid_revision_and_empty_file_list(self) -> None:
        with self.subTest(case="revision"):
            path = self.write_manifest([], source_revision="not-a-commit")
            with self.assertRaisesRegex(ValueError, "source_revision"):
                supplement.read_and_validate_manifest(path)
        with self.subTest(case="empty"):
            path = self.write_manifest([])
            with self.assertRaisesRegex(ValueError, "non-empty array"):
                supplement.read_and_validate_manifest(path)

    def test_archive_is_deterministic_and_contains_verified_sources(self) -> None:
        payload = b"exact source bytes\n"
        self.write_source("src/example.py", payload)
        instructions = self.root / "papers" / "Paper-A" / "CODE_SUPPLEMENT_README.md"
        instructions.parent.mkdir(parents=True, exist_ok=True)
        instructions.write_text("Reproduce Paper-A.\n", encoding="utf-8")
        manifest_path = self.write_manifest([self.entry("src/example.py", payload)])
        first = self.root / "out" / "first.zip"
        second = self.root / "out" / "second.zip"

        self.assertEqual(supplement.build_archive(manifest_path, first), 1)
        self.assertEqual(supplement.build_archive(manifest_path, second), 1)
        self.assertEqual(first.read_bytes(), second.read_bytes())

        with ZipFile(first) as archive:
            self.assertIsNone(archive.testzip())
            self.assertEqual(
                set(archive.namelist()),
                {
                    "Paper-A-Code-Supplement/code-manifest.json",
                    "Paper-A-Code-Supplement/CODE_SUPPLEMENT_README.md",
                    "Paper-A-Code-Supplement/src/example.py",
                },
            )
            self.assertEqual(
                archive.read("Paper-A-Code-Supplement/src/example.py"), payload
            )

    def test_archive_requires_reproduction_instructions(self) -> None:
        payload = b"x"
        self.write_source("src/example.py", payload)
        manifest_path = self.write_manifest([self.entry("src/example.py", payload)])
        with self.assertRaisesRegex(ValueError, "missing supplement instructions"):
            supplement.build_archive(manifest_path, self.root / "out.zip")


if __name__ == "__main__":
    unittest.main()
