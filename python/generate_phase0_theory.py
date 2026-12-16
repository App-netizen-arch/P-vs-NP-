#!/usr/bin/env python3
"""Generate the Phase 0 Isabelle register from the validated JSON manifest."""
from __future__ import annotations
import argparse
import json
import sys
from pathlib import Path
from validate_source_manifest import MANIFEST, ROOT, validate_data

OUTPUT = ROOT / "formal" / "phase0" / "Phase0_Provenance.thy"


def render_theory(data: dict) -> str:
    records = data["sources"]
    ids = [record["id"] for record in records]
    pages = [record["page_count"] for record in records]
    constructors = " | ".join(ids)
    equations = "\n".join(
        f'| "source_page_count {sid} = {count}"'
        for sid, count in zip(ids[1:], pages[1:])
    )
    inventory = ", ".join(ids)
    page_list = ", ".join(str(page) for page in pages)
    n = len(ids)
    return f'''theory Phase0_Provenance
  imports Main
begin

(*
  GENERATED FILE. Source: sources/source-manifest.json.
  Regenerate with: python python/generate_phase0_theory.py
  CI checks that this export is current before building the session.
  This theory proves properties of the generated finite register only.
*)

datatype source_id = {constructors}

fun source_page_count :: "source_id => nat" where
  "source_page_count {ids[0]} = {pages[0]}"
{equations}

definition source_inventory :: "source_id list" where
  "source_inventory = [{inventory}]"

lemma source_inventory_length:
  "length source_inventory = {n}"
  unfolding source_inventory_def by simp

lemma source_inventory_distinct:
  "distinct source_inventory"
  unfolding source_inventory_def by simp

lemma source_inventory_order:
  "source_inventory = [{inventory}]"
  unfolding source_inventory_def by simp

lemma source_inventory_page_counts:
  "map source_page_count source_inventory = [{page_list}]"
  unfolding source_inventory_def by simp

theorem source_manifest_export_consistent:
  "length source_inventory = {n}
   & distinct source_inventory
   & source_inventory = [{inventory}]
   & map source_page_count source_inventory = [{page_list}]"
  using source_inventory_length source_inventory_distinct
    source_inventory_order source_inventory_page_counts
  by blast

end
'''


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true", help="fail if theory is stale")
    args = parser.parse_args()
    try:
        data = json.loads(MANIFEST.read_text(encoding="utf-8"))
    except (OSError, json.JSONDecodeError) as exc:
        print(f"cannot load manifest: {exc}", file=sys.stderr)
        return 2
    errors = validate_data(data)
    if errors:
        print("manifest validation failed; theory was not generated:", file=sys.stderr)
        for error in errors:
            print(f"- {error}", file=sys.stderr)
        return 2
    expected = render_theory(data)
    if args.check:
        try:
            actual = OUTPUT.read_text(encoding="utf-8")
        except OSError as exc:
            print(f"cannot read generated theory {OUTPUT}: {exc}", file=sys.stderr)
            return 2
        if actual != expected:
            print("Phase 0 theory is stale; run python python/generate_phase0_theory.py.", file=sys.stderr)
            return 1
        print("PHASE 0 THEORY EXPORT: PASS")
        return 0
    OUTPUT.parent.mkdir(parents=True, exist_ok=True)
    OUTPUT.write_text(expected, encoding="utf-8")
    print(f"Generated {OUTPUT.relative_to(ROOT)} from the validated JSON manifest.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
