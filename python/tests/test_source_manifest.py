"""Tests for the Phase 0 provenance manifest validator."""
import copy
import json
import sys
import unittest
from pathlib import Path

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))
from validate_source_manifest import validate_manifest  # noqa: E402


MANIFEST_PATH = Path(__file__).resolve().parents[2] / "sources" / "source-manifest.json"


class SourceManifestTests(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.manifest = json.loads(MANIFEST_PATH.read_text(encoding="utf-8"))

    def test_checked_in_manifest_is_valid(self):
        self.assertEqual(validate_manifest(self.manifest), [])

    def test_placeholder_status_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["status"] = "placeholder"
        self.assertTrue(any("status must be 'reviewed'" in e for e in validate_manifest(candidate)))

    def test_duplicate_source_id_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["sources"].append(copy.deepcopy(candidate["sources"][0]))
        self.assertTrue(any("duplicate source id" in e for e in validate_manifest(candidate)))

    def test_missing_primary_source_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["sources"] = [s for s in candidate["sources"] if s["role"] != "primary"]
        self.assertTrue(any("exactly one primary source" in e for e in validate_manifest(candidate)))

    def test_bad_git_blob_sha_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["sources"][0]["local_copy"]["git_blob_sha1"] = "not-a-sha"
        self.assertTrue(any("git_blob_sha1" in e for e in validate_manifest(candidate)))

    def test_unknown_crosswalk_source_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["crosswalk"][0]["source_id"] = "missing-source"
        self.assertTrue(any("references unknown source" in e for e in validate_manifest(candidate)))

    def test_duplicate_crosswalk_id_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["crosswalk"].append(copy.deepcopy(candidate["crosswalk"][0]))
        self.assertTrue(any("duplicate crosswalk id" in e for e in validate_manifest(candidate)))

    def test_boolean_schema_version_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["schema_version"] = True
        self.assertTrue(any("schema_version must be integer 1" in e for e in validate_manifest(candidate)))

    def test_invalid_review_date_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["review_date"] = "yesterday"
        self.assertTrue(any("valid ISO date" in e for e in validate_manifest(candidate)))

    def test_blank_author_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["sources"][0]["authors"] = ["   "]
        self.assertTrue(any("authors must be a non-empty list" in e for e in validate_manifest(candidate)))

    def test_non_string_author_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["sources"][0]["authors"] = [42]
        self.assertTrue(any("authors must be a non-empty list" in e for e in validate_manifest(candidate)))

    def test_unknown_source_role_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["sources"][1]["role"] = "miscellaneous"
        self.assertTrue(any("role must be one of" in e for e in validate_manifest(candidate)))

    def test_non_string_source_role_is_rejected_without_crashing(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["sources"][1]["role"] = ["supporting_reference"]
        errors = validate_manifest(candidate)
        self.assertTrue(any("role must be one of" in e for e in errors))

    def test_boolean_byte_count_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["sources"][0]["local_copy"]["bytes"] = True
        self.assertTrue(any("bytes must be a positive integer" in e for e in validate_manifest(candidate)))

    def test_malformed_commit_or_tree_sha_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["repository_snapshot"]["tree_sha"] = "not-a-tree"
        self.assertTrue(any("repository_snapshot.tree_sha" in e for e in validate_manifest(candidate)))

    def test_non_string_crosswalk_source_id_is_rejected_without_crashing(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["crosswalk"][0]["source_id"] = ["target-vixra-2412.0121-v1"]
        errors = validate_manifest(candidate)
        self.assertTrue(any("crosswalk[0].source_id must be a non-empty string" in e for e in errors))

    def test_invalid_source_locator_is_rejected(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["sources"][0]["locator"] = "not a URL"
        self.assertTrue(any("locator must be an absolute HTTPS URL" in e for e in validate_manifest(candidate)))

    def test_malformed_https_url_is_rejected_without_crashing(self):
        candidate = copy.deepcopy(self.manifest)
        candidate["sources"][0]["locator"] = "https://[broken"
        errors = validate_manifest(candidate)
        self.assertTrue(any("locator must be an absolute HTTPS URL" in e for e in errors))


if __name__ == "__main__":
    unittest.main()
