theory Phase0_Provenance
  imports Main
begin

text ‹
  Phase 0 formalizes only the finite source register and its provenance
  bookkeeping. It does not formalize, assume, or endorse any mathematical
  statement about problem spaces, complexity, isotopes, P, or NP.

  The inventory is intentionally an explicit finite list. Page counts are
  those of the retrieved PDF copies recorded in the repository manifest.
  A successful build checks this bookkeeping theory, not the truth of the
  source papers or the correctness of the P-versus-NP argument.
›

datatype source_id = S01 | S02 | S03 | S04 | S05 | S06 | S07 | S08

record source_record =
  sid :: source_id
  title :: string
  author :: string
  source_date :: string
  page_count :: nat
  source_url :: string
  source_locator :: string
  research_role :: string

definition expected_source_ids :: "source_id list" where
  "expected_source_ids = [S01, S02, S03, S04, S05, S06, S07, S08]"

definition source_inventory :: "source_record list" where
  "source_inventory =
    [⦇sid = S01,
       title = ''On the Theory of Problems and Their Solution Spaces'',
       author = ''Theophilus Agama'', source_date = ''2022-11-15'',
       page_count = 7,
       source_url = ''https://www.scienceopen.com/hosted-document?doi=10.14293/111.000/000051.v1'',
       source_locator = ''https://www.scienceopen.com/document_file/bdd67e97-0150-4050-8b0a-03e256372ebc/ScienceOpenPreprint/logic%20theory.pdf'',
       research_role = ''Foundational problem and solution spaces''⦈,
     ⦇sid = S02,
       title = ''On the Topology of Problems and Their Solutions'',
       author = ''Theophilus Agama'', source_date = ''2023-03-07'',
       page_count = 7,
       source_url = ''https://www.scienceopen.com/hosted-document?doi=10.14293/111.000/000058.v1'',
       source_locator = ''https://www.scienceopen.com/document_file/614ed3ab-a585-45d4-8e26-970e7c23be05/ScienceOpenPreprint/problem%20topology.pdf'',
       research_role = ''Separability and quotient spaces''⦈,
     ⦇sid = S03,
       title = ''On the Time Complexity of Problem and Solution Spaces'',
       author = ''Theophilus Agama'', source_date = ''2024-09-07'',
       page_count = 6,
       source_url = ''https://mail.vixra.org/pdf/2409.0036v1.pdf'',
       source_locator = ''viXra:2409.0036v1'',
       research_role = ''Resolution and verification complexity''⦈,
     ⦇sid = S04,
       title = ''Analysis on the Topology of Problem Spaces'',
       author = ''Theophilus Agama'', source_date = ''2024-10-19'',
       page_count = 7,
       source_url = ''https://www.vixra.org/pdf/2410.0112v1.pdf'',
       source_locator = ''viXra:2410.0112v1'',
       research_role = ''Topological constructions''⦈,
     ⦇sid = S05,
       title = ''On Maps Between Problem and Solution Spaces'',
       author = ''Theophilus Agama'', source_date = ''2024-12-01'',
       page_count = 5,
       source_url = ''https://www.vixra.org/pdf/2412.0001v1.pdf'',
       source_locator = ''viXra:2412.0001v1'',
       research_role = ''Maps and isotope framework''⦈,
     ⦇sid = S06,
       title = ''A Progress on the P vs NP Problem'',
       author = ''Theophilus Agama'', source_date = ''2024-12-19'',
       page_count = 13,
       source_url = ''https://mail.vixra.org/pdf/2412.0121v1.pdf'',
       source_locator = ''viXra:2412.0121v1; user attachment pvsnp.pdf'',
       research_role = ''Target P versus NP manuscript''⦈,
     ⦇sid = S07,
       title = ''Problem Theory'',
       author = ''Theophilus Agama'', source_date = ''2024-12-17'',
       page_count = 24,
       source_url = ''https://www.vixra.org/pdf/2412.0103v1.pdf'',
       source_locator = ''viXra:2412.0103v1'',
       research_role = ''2024 consolidated predecessor''⦈,
     ⦇sid = S08,
       title = ''Problem Theory and Application to the P vs NP Problem'',
       author = ''Theophilus Agama'', source_date = ''2026-06-25'',
       page_count = 33,
       source_url = ''https://www.vixra.org/pdf/2412.0103v2.pdf'',
       source_locator = ''viXra:2412.0103v2; Academia DOI 10.13140/RG.2.2.35010.34244'',
       research_role = ''2026 revised consolidated manuscript''⦈]"

definition nonempty_record :: "source_record ⇒ bool" where
  "nonempty_record r ⟷
     title r ≠ [] ∧ author r ≠ [] ∧ source_date r ≠ [] ∧
     source_url r ≠ [] ∧ source_locator r ≠ [] ∧ research_role r ≠ [] ∧
     page_count r > 0"

definition unique_source_ids :: "source_record list ⇒ bool" where
  "unique_source_ids rs ⟷ distinct (map sid rs)"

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
  "map sid source_inventory = expected_source_ids"
  unfolding source_inventory_def expected_source_ids_def by simp

lemma source_inventory_ids_are_unique:
  "unique_source_ids source_inventory"
  unfolding unique_source_ids_def
  using source_inventory_ids_are_complete expected_source_ids_are_distinct
  by simp

lemma source_inventory_records_are_nonempty:
  "∀r ∈ set source_inventory. nonempty_record r"
  unfolding source_inventory_def nonempty_record_def by simp

lemma source_inventory_page_counts:
  "map page_count source_inventory = [7, 7, 6, 7, 5, 13, 24, 33]"
  unfolding source_inventory_def by simp

theorem source_inventory_is_well_formed:
  "well_formed_inventory source_inventory"
  unfolding well_formed_inventory_def
  using source_inventory_ids_are_unique source_inventory_records_are_nonempty
  by simp

end