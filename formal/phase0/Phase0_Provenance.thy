theory Phase0_Provenance
  imports Main "HOL.String"
begin

(*
  Phase 0 formalizes only the finite source register and its provenance
  bookkeeping. It does not formalize, assume, or endorse any mathematical
  statement about problem spaces, complexity, isotopes, P, or NP.

  The inventory is an explicit finite list. Page counts refer to the retrieved
  PDF copies recorded in the repository manifest. A successful build checks
  this bookkeeping theory, not the truth of the source papers or the
  correctness of the P-versus-NP argument.
*)

datatype source_record =
  Source_Record string string string string nat string string string

fun record_id :: "source_record ⇒ string" where
  "record_id (Source_Record i t a d p u l r) = i"

fun record_title :: "source_record ⇒ string" where
  "record_title (Source_Record i t a d p u l r) = t"

fun record_author :: "source_record ⇒ string" where
  "record_author (Source_Record i t a d p u l r) = a"

fun record_date :: "source_record ⇒ string" where
  "record_date (Source_Record i t a d p u l r) = d"

fun record_pages :: "source_record ⇒ nat" where
  "record_pages (Source_Record i t a d p u l r) = p"

fun record_url :: "source_record ⇒ string" where
  "record_url (Source_Record i t a d p u l r) = u"

fun record_locator :: "source_record ⇒ string" where
  "record_locator (Source_Record i t a d p u l r) = l"

fun record_role :: "source_record ⇒ string" where
  "record_role (Source_Record i t a d p u l r) = r"

definition expected_source_ids :: "string list" where
  "expected_source_ids = [''S01'', ''S02'', ''S03'', ''S04'', ''S05'', ''S06'', ''S07'', ''S08'']"

definition source_inventory :: "source_record list" where
  "source_inventory =
    [Source_Record ''S01''
       ''On the Theory of Problems and Their Solution Spaces''
       ''Theophilus Agama'' ''2022-11-15'' 7
       ''https://www.scienceopen.com/hosted-document?doi=10.14293/111.000/000051.v1''
       ''https://www.scienceopen.com/document_file/bdd67e97-0150-4050-8b0a-03e256372ebc/ScienceOpenPreprint/logic%20theory.pdf''
       ''Foundational problem and solution spaces'',
     Source_Record ''S02''
       ''On the Topology of Problems and Their Solutions''
       ''Theophilus Agama'' ''2023-03-07'' 7
       ''https://www.scienceopen.com/hosted-document?doi=10.14293/111.000/000058.v1''
       ''https://www.scienceopen.com/document_file/614ed3ab-a585-45d4-8e26-970e7c23be05/ScienceOpenPreprint/problem%20topology.pdf''
       ''Separability and quotient spaces'',
     Source_Record ''S03''
       ''On the Time Complexity of Problem and Solution Spaces''
       ''Theophilus Agama'' ''2024-09-07'' 6
       ''https://mail.vixra.org/pdf/2409.0036v1.pdf''
       ''viXra:2409.0036v1''
       ''Resolution and verification complexity'',
     Source_Record ''S04''
       ''Analysis on the Topology of Problem Spaces''
       ''Theophilus Agama'' ''2024-10-19'' 7
       ''https://www.vixra.org/pdf/2410.0112v1.pdf''
       ''viXra:2410.0112v1''
       ''Topological constructions'',
     Source_Record ''S05''
       ''On Maps Between Problem and Solution Spaces''
       ''Theophilus Agama'' ''2024-12-01'' 5
       ''https://www.vixra.org/pdf/2412.0001v1.pdf''
       ''viXra:2412.0001v1''
       ''Maps and isotope framework'',
     Source_Record ''S06''
       ''A Progress on the P vs NP Problem''
       ''Theophilus Agama'' ''2024-12-19'' 13
       ''https://mail.vixra.org/pdf/2412.0121v1.pdf''
       ''viXra:2412.0121v1; user attachment pvsnp.pdf''
       ''Target P versus NP manuscript'',
     Source_Record ''S07''
       ''Problem Theory''
       ''Theophilus Agama'' ''2024-12-17'' 24
       ''https://www.vixra.org/pdf/2412.0103v1.pdf''
       ''viXra:2412.0103v1''
       ''2024 consolidated predecessor'',
     Source_Record ''S08''
       ''Problem Theory and Application to the P vs NP Problem''
       ''Theophilus Agama'' ''2026-06-25'' 33
       ''https://www.vixra.org/pdf/2412.0103v2.pdf''
       ''viXra:2412.0103v2; Academia DOI 10.13140/RG.2.2.35010.34244''
       ''2026 revised consolidated manuscript'']"

fun nonempty_record :: "source_record ⇒ bool" where
  "nonempty_record (Source_Record i t a d p u l r) ⟷
     t ≠ [] ∧ a ≠ [] ∧ d ≠ [] ∧ p > 0 ∧
     u ≠ [] ∧ l ≠ [] ∧ r ≠ []"

definition unique_source_ids :: "source_record list ⇒ bool" where
  "unique_source_ids rs ⟷ distinct (map record_id rs)"

definition well_formed_inventory :: "source_record list ⇒ bool" where
  "well_formed_inventory rs ⟷
     unique_source_ids rs ∧ (∀r ∈ set rs. nonempty_record r)"

lemma expected_source_ids_are_distinct:
  "distinct expected_source_ids"
  unfolding expected_source_ids_def by simp

lemma source_inventory_has_eight_records:
  "length source_inventory = 8"
  unfolding source_inventory_def by simp

lemma source_inventory_ids_are_complete:
  "map record_id source_inventory = expected_source_ids"
  unfolding source_inventory_def expected_source_ids_def by simp

lemma source_inventory_ids_are_unique:
  "unique_source_ids source_inventory"
  unfolding unique_source_ids_def
  using source_inventory_ids_are_complete expected_source_ids_are_distinct
  by simp

lemma source_inventory_records_are_nonempty:
  "∀r ∈ set source_inventory. nonempty_record r"
  unfolding source_inventory_def by simp

lemma source_inventory_page_counts:
  "map record_pages source_inventory = [7, 7, 6, 7, 5, 13, 24, 33]"
  unfolding source_inventory_def by simp

theorem source_inventory_is_well_formed:
  "well_formed_inventory source_inventory"
  unfolding well_formed_inventory_def
  using source_inventory_ids_are_unique source_inventory_records_are_nonempty
  by simp

end