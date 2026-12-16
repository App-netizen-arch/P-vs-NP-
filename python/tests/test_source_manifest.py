"""Regression tests for Phase 0 manifest validation and generated export."""
from __future__ import annotations
import copy
import json
import sys
import unittest
from pathlib import Path

PYTHON_DIR = Path(__file__).resolve().parents[1]
ROOT = PYTHON_DIR.parent
sys.path.insert(0, str(PYTHON_DIR))
from generate_phase0_theory import OUTPUT, render_theory
from validate_source_manifest import validate_data


class SourceManifestTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.manifest = json.loads((ROOT / "sources" / "source-manifest.json").read_text(encoding="utf-8"))

    def changed(self, mutate):
        data = copy.deepcopy(self.manifest)
        mutate(data)
        return validate_data(data)

    def assert_error(self, errors, fragment):
        self.assertTrue(any(fragment in error for error in errors), errors)

    def test_repository_manifest_is_valid(self):
        self.assertEqual(validate_data(self.manifest), [])

    def test_duplicate_identifier_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][1].update(id=d["sources"][0]["id"]))
        self.assert_error(errors, "duplicate source id")

    def test_missing_source_is_rejected(self):
        errors = self.changed(lambda d: d["sources"].pop())
        self.assert_error(errors, "missing required source IDs")
        self.assert_error(errors, "expected 8 source records")

    def test_unexpected_source_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][0].update(id="S09"))
        self.assert_error(errors, "unexpected source IDs")

    def test_noncanonical_order_is_rejected(self):
        errors = self.changed(lambda d: d["sources"].reverse())
        self.assert_error(errors, "canonical order")

    def test_invalid_scheme_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][0].update(url="ftp://example.org/paper.pdf"))
        self.assert_error(errors, "absolute HTTP(S) URL")

    def test_relative_url_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][0].update(url="/paper.pdf"))
        self.assert_error(errors, "absolute HTTP(S) URL")

    def test_missing_url_host_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][0].update(url="https:///paper.pdf"))
        self.assert_error(errors, "valid host")

    def test_invalid_port_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][0].update(url="https://example.org:99999/paper.pdf"))
        self.assert_error(errors, "valid host")

    def test_url_userinfo_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][0].update(url="https://user:pass@example.org/paper.pdf"))
        self.assert_error(errors, "valid host")

    def test_zero_page_count_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][0].update(page_count=0))
        self.assert_error(errors, "positive integer")

    def test_boolean_page_count_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][0].update(page_count=True))
        self.assert_error(errors, "positive integer")

    def test_page_count_must_match_reviewed_source_version(self):
        errors = self.changed(lambda d: d["sources"][1].update(page_count=6))
        self.assert_error(errors, "reviewed PDF baseline 7")

    def test_invalid_calendar_date_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][0].update(date="2022-99-99"))
        self.assert_error(errors, "real YYYY-MM-DD date")

    def test_non_date_iso_datetime_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][0].update(date="2022-11-15T00:00:00"))
        self.assert_error(errors, "real YYYY-MM-DD date")

    def test_source_date_must_match_reviewed_baseline(self):
        errors = self.changed(lambda d: d["sources"][0].update(date="2022-11-16"))
        self.assert_error(errors, "reviewed baseline")

    def test_bad_submission_date_is_rejected(self):
        errors = self.changed(lambda d: d["sources"][5].update(submission_date="2024-13-20"))
        self.assert_error(errors, "submission_date must be a real")

    def test_top_level_project_is_checked(self):
        errors = self.changed(lambda d: d.update(project="another-project"))
        self.assert_error(errors, "project must be")

    def test_top_level_schema_version_is_checked(self):
        errors = self.changed(lambda d: d.update(schema_version="99"))
        self.assert_error(errors, "schema_version must be")

    def test_top_level_verified_date_is_checked(self):
        errors = self.changed(lambda d: d.update(verified_on="2026-12-16T00:00:00"))
        self.assert_error(errors, "verified_on must be")

    def test_related_record_is_validated(self):
        errors = self.changed(lambda d: d["sources"][7]["related_records"][0].update(page_count=0))
        self.assert_error(errors, "related_records[0].page_count")

    def test_non_object_root_is_rejected(self):
        self.assertTrue(validate_data([]))

    def test_non_object_record_is_reported(self):
        errors = self.changed(lambda d: d["sources"].__setitem__(0, "not-a-record"))
        self.assert_error(errors, "must be an object")

    def test_title_must_match_reviewed_source(self):
        errors = self.changed(lambda d: d["sources"][0].update(title="A different title"))
        self.assert_error(errors, "title for S01 must match reviewed baseline")

    def test_primary_url_must_match_selected_version(self):
        errors = self.changed(lambda d: d["sources"][1].update(url="https://example.org/other.pdf"))
        self.assert_error(errors, "url for S02 must match reviewed baseline")

    def test_scienceopen_pdf_url_must_match_selected_version(self):
        errors = self.changed(lambda d: d["sources"][0].update(pdf_url="https://example.org/other.pdf"))
        self.assert_error(errors, "pdf_url for S01 must match reviewed baseline")

    def test_archive_identifier_must_match_selected_version(self):
        errors = self.changed(lambda d: d["sources"][2].update(identifier="viXra:2409.9999v1"))
        self.assert_error(errors, "identifier for S03 must match reviewed baseline")

    def test_s08_academia_related_record_is_separate(self):
        errors = self.changed(lambda d: d["sources"][7]["related_records"][0].update(page_count=33))
        self.assert_error(errors, "related_records must preserve the reviewed Academia record separately")

    def test_generated_theory_matches_manifest(self):
        expected = render_theory(self.manifest)
        actual = OUTPUT.read_text(encoding="utf-8")
        self.assertEqual(actual, expected)
        self.assertIn("source_manifest_export_consistent", actual)
        self.assertNotIn("source_inventory_provenance_verified", actual)


if __name__ == "__main__":
    unittest.main()
