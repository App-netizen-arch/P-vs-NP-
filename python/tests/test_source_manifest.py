"""Tests for the Phase 0 provenance manifest validator."""
import copy
import json
import sys
import unittest
from pathlib import Path

PYTHON_ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(PYTHON_ROOT))
from validate_source_manifest import validate_manifest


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


if __name__ == "__main__":
    unittest.main()
