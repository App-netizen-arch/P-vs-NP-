"""Unit tests for the offline Phase 0 manifest validator."""
from __future__ import annotations

import copy
import json
import sys
import unittest
from pathlib import Path

PYTHON_DIR = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_DIR))
from validate_source_manifest import validate_data  # noqa: E402


class SourceManifestTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls) -> None:
        manifest_path = PYTHON_DIR.parent / "sources" / "source-manifest.json"
        cls.manifest = json.loads(manifest_path.read_text(encoding="utf-8"))

    def test_repository_manifest_is_valid(self) -> None:
        self.assertEqual(validate_data(self.manifest), [])

    def test_duplicate_identifier_is_rejected(self) -> None:
        data = copy.deepcopy(self.manifest)
        data["sources"][1]["id"] = data["sources"][0]["id"]
        self.assertTrue(any("duplicate source id" in e for e in validate_data(data)))

    def test_missing_source_is_rejected(self) -> None:
        data = copy.deepcopy(self.manifest)
        data["sources"].pop()
        errors = validate_data(data)
        self.assertTrue(any("missing required source IDs" in e for e in errors))
        self.assertTrue(any("expected 8 source records" in e for e in errors))

    def test_invalid_scheme_is_rejected(self) -> None:
        data = copy.deepcopy(self.manifest)
        data["sources"][0]["url"] = "ftp://example.org/paper.pdf"
        self.assertTrue(any("absolute HTTP(S) URL" in e for e in validate_data(data)))

    def test_relative_url_is_rejected(self) -> None:
        data = copy.deepcopy(self.manifest)
        data["sources"][0]["url"] = "/paper.pdf"
        self.assertTrue(any("absolute HTTP(S) URL" in e for e in validate_data(data)))

    def test_zero_page_count_is_rejected(self) -> None:
        data = copy.deepcopy(self.manifest)
        data["sources"][0]["page_count"] = 0
        self.assertTrue(any("positive integer" in e for e in validate_data(data)))

    def test_boolean_page_count_is_rejected(self) -> None:
        data = copy.deepcopy(self.manifest)
        data["sources"][0]["page_count"] = True
        self.assertTrue(any("positive integer" in e for e in validate_data(data)))

    def test_invalid_date_is_rejected(self) -> None:
        data = copy.deepcopy(self.manifest)
        data["sources"][0]["date"] = "2022-99-99"
        self.assertTrue(any("ISO YYYY-MM-DD" in e for e in validate_data(data)))

    def test_non_object_root_is_rejected(self) -> None:
        self.assertTrue(validate_data([]))

    def test_non_object_record_is_reported(self) -> None:
        data = copy.deepcopy(self.manifest)
        data["sources"][0] = "not-a-record"
        self.assertTrue(any("must be an object" in e for e in validate_data(data)))


if __name__ == "__main__":
    unittest.main()