theory Phase0_Provenance
  imports Main
begin

(*
  Phase 0 formalizes the finite source-ID register and page-count metadata.
  Full bibliographic strings and retrieval notes are checked by the Python
  manifest validator. This theory makes no assumptions about the mathematical
  claims in S01-S08.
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

definition source_inventory where
  "source_inventory = [S01, S02, S03, S04, S05, S06, S07, S08]"

lemma source_inventory_length:
  "length source_inventory = 8"
  unfolding source_inventory_def by simp

lemma source_inventory_is_distinct:
  "distinct source_inventory"
  unfolding source_inventory_def by simp

lemma source_inventory_exact:
  "source_inventory = [S01, S02, S03, S04, S05, S06, S07, S08]"
  unfolding source_inventory_def by simp

lemma source_inventory_page_counts:
  "map source_page_count source_inventory = [7, 7, 6, 7, 5, 13, 24, 33]"
  unfolding source_inventory_def by simp

theorem source_inventory_provenance_verified:
  "length source_inventory = 8
   & distinct source_inventory
   & map source_page_count source_inventory = [7, 7, 6, 7, 5, 13, 24, 33]"
  using source_inventory_length source_inventory_is_distinct
    source_inventory_page_counts
  by blast

end