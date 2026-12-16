theory Phase0_Provenance
  imports Main
begin

(*
  Phase 0 formalizes the finite numeric index of the recovered source corpus.
  Source indices 1 through 8 correspond, in order, to S01 through S08 in
  sources/source-manifest.json. The manifest and Python tests retain and check
  the human-readable titles, authors, dates, URLs, locators, and roles.

  This theory proves only the finite index/page-count bookkeeping. It does
  not formalize or endorse any mathematical statement about problem spaces,
  complexity, isotopes, P, or NP.
*)

type_synonym source_record = "nat × nat"

definition expected_source_ids :: "nat list" where
  "expected_source_ids = [1, 2, 3, 4, 5, 6, 7, 8]"

definition source_inventory :: "source_record list" where
  "source_inventory =
    [(1, 7), (2, 7), (3, 6), (4, 7),
     (5, 5), (6, 13), (7, 24), (8, 33)]"

definition record_id :: "source_record ⇒ nat" where
  "record_id r = fst r"

definition record_pages :: "source_record ⇒ nat" where
  "record_pages r = snd r"

definition unique_source_ids :: "source_record list ⇒ bool" where
  "unique_source_ids rs ⟷ distinct (map record_id rs)"

definition valid_source_record :: "source_record ⇒ bool" where
  "valid_source_record r ⟷ record_id r > 0 ∧ record_pages r > 0"

definition well_formed_inventory :: "source_record list ⇒ bool" where
  "well_formed_inventory rs ⟷
     unique_source_ids rs ∧ (∀r ∈ set rs. valid_source_record r)"

lemma expected_source_ids_are_distinct:
  "distinct expected_source_ids"
  unfolding expected_source_ids_def by simp

lemma source_inventory_has_eight_records:
  "length source_inventory = 8"
  unfolding source_inventory_def by simp

lemma source_inventory_ids_are_complete:
  "map record_id source_inventory = expected_source_ids"
  unfolding source_inventory_def record_id_def expected_source_ids_def
  by simp

lemma source_inventory_ids_are_unique:
  "unique_source_ids source_inventory"
  unfolding unique_source_ids_def
  using source_inventory_ids_are_complete expected_source_ids_are_distinct
  by simp

lemma source_inventory_records_are_valid:
  "∀r ∈ set source_inventory. valid_source_record r"
  unfolding source_inventory_def valid_source_record_def
    record_id_def record_pages_def
  by simp

lemma source_inventory_page_counts:
  "map record_pages source_inventory = [7, 7, 6, 7, 5, 13, 24, 33]"
  unfolding source_inventory_def record_pages_def by simp

theorem source_inventory_is_well_formed:
  "well_formed_inventory source_inventory"
  unfolding well_formed_inventory_def
  using source_inventory_ids_are_unique source_inventory_records_are_valid
  by simp

end