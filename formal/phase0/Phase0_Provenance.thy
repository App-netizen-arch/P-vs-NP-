theory Phase0_Provenance
  imports Main
begin

(*
  GENERATED FILE. Source: sources/source-manifest.json.
  Regenerate with: python python/generate_phase0_theory.py
  CI checks that this export is current before building the session.
  This theory proves properties of the generated finite register only.
*)

datatype source_id = S01 | S02 | S03 | S04 | S05 | S06 | S07 | S08

fun source_page_count :: "source_id => nat" where
  "source_page_count S01 = 7"
| "source_page_count S02 = 7"
| "source_page_count S03 = 6"
| "source_page_count S04 = 7"
| "source_page_count S05 = 5"
| "source_page_count S06 = 13"
| "source_page_count S07 = 24"
| "source_page_count S08 = 33"

definition source_inventory :: "source_id list" where
  "source_inventory = [S01, S02, S03, S04, S05, S06, S07, S08]"

lemma source_inventory_length:
  "length source_inventory = 8"
  unfolding source_inventory_def by simp

lemma source_inventory_distinct:
  "distinct source_inventory"
  unfolding source_inventory_def by simp

lemma source_inventory_order:
  "source_inventory = [S01, S02, S03, S04, S05, S06, S07, S08]"
  unfolding source_inventory_def by simp

lemma source_inventory_page_counts:
  "map source_page_count source_inventory = [7, 7, 6, 7, 5, 13, 24, 33]"
  unfolding source_inventory_def by simp

theorem source_manifest_export_consistent:
  "length source_inventory = 8
   & distinct source_inventory
   & source_inventory = [S01, S02, S03, S04, S05, S06, S07, S08]
   & map source_page_count source_inventory = [7, 7, 6, 7, 5, 13, 24, 33]"
  using source_inventory_length source_inventory_distinct
    source_inventory_order source_inventory_page_counts
  by blast

end
