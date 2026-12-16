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
  Source_Record String.literal String.literal String.literal String.literal nat String.literal String.literal String.literal

fun record_id :: "source_record ⇒ String.literal" where
  "record_id (Source_Record i t a d p u l r) = i"

fun record_title :: "source_record ⇒ String.literal" where
  "record_title (Source_Record i t a d p u l r) = t"

fun record_author :: "source_record ⇒ String.literal" where
  "record_author (Source_Record i t a d p u l r) = a"

fun record_date :: "source_record ⇒ String.literal" where
  "record_date (Source_Record i t a d p u l r) = d"

fun record_pages :: "source_record ⇒ nat" where
  "record_pages (Source_Record i t a d p u l r) = p"

fun record_url :: "source_record ⇒ String.literal" where
  "record_url (Source_Record i t a d p u l r) = u"

fun record_locator :: "source_record ⇒ String.literal" where
  "record_locator (Source_Record i t a d p u l r) = l"

fun record_role :: "source_record ⇒ String.literal" where
  "record_role (Source_Record i t a d p u l r) = r"

definition expected_source_ids :: "String.literal list" where
  "expected_source_ids = [STR ''S01STR '', STR ''S02STR '', STR ''S03STR '', STR ''S04STR '', STR ''S05STR '', STR ''S06STR '', STR ''S07STR '', STR ''S08STR '']"

definition source_inventory :: "source_record list" where
  "source_inventory =
    [Source_Record STR ''S01STR ''
       STR ''On the Theory of Problems and Their Solution SpacesSTR ''
       STR ''Theophilus AgamaSTR '' STR ''2022-11-15STR '' 7
       STR ''https://www.scienceopen.com/hosted-document?doi=10.14293/111.000/000051.v1STR ''
       STR ''https://www.scienceopen.com/document_file/bdd67e97-0150-4050-8b0a-03e256372ebc/ScienceOpenPreprint/logic%20theory.pdfSTR ''
       STR ''Foundational problem and solution spacesSTR '',
     Source_Record STR ''S02STR ''
       STR ''On the Topology of Problems and Their SolutionsSTR ''
       STR ''Theophilus AgamaSTR '' STR ''2023-03-07STR '' 7
       STR ''https://www.scienceopen.com/hosted-document?doi=10.14293/111.000/000058.v1STR ''
       STR ''https://www.scienceopen.com/document_file/614ed3ab-a585-45d4-8e26-970e7c23be05/ScienceOpenPreprint/problem%20topology.pdfSTR ''
       STR ''Separability and quotient spacesSTR '',
     Source_Record STR ''S03STR ''
       STR ''On the Time Complexity of Problem and Solution SpacesSTR ''
       STR ''Theophilus AgamaSTR '' STR ''2024-09-07STR '' 6
       STR ''https://mail.vixra.org/pdf/2409.0036v1.pdfSTR ''
       STR ''viXra:2409.0036v1STR ''
       STR ''Resolution and verification complexitySTR '',
     Source_Record STR ''S04STR ''
       STR ''Analysis on the Topology of Problem SpacesSTR ''
       STR ''Theophilus AgamaSTR '' STR ''2024-10-19STR '' 7
       STR ''https://www.vixra.org/pdf/2410.0112v1.pdfSTR ''
       STR ''viXra:2410.0112v1STR ''
       STR ''Topological constructionsSTR '',
     Source_Record STR ''S05STR ''
       STR ''On Maps Between Problem and Solution SpacesSTR ''
       STR ''Theophilus AgamaSTR '' STR ''2024-12-01STR '' 5
       STR ''https://www.vixra.org/pdf/2412.0001v1.pdfSTR ''
       STR ''viXra:2412.0001v1STR ''
       STR ''Maps and isotope frameworkSTR '',
     Source_Record STR ''S06STR ''
       STR ''A Progress on the P vs NP ProblemSTR ''
       STR ''Theophilus AgamaSTR '' STR ''2024-12-19STR '' 13
       STR ''https://mail.vixra.org/pdf/2412.0121v1.pdfSTR ''
       STR ''viXra:2412.0121v1; user attachment pvsnp.pdfSTR ''
       STR ''Target P versus NP manuscriptSTR '',
     Source_Record STR ''S07STR ''
       STR ''Problem TheorySTR ''
       STR ''Theophilus AgamaSTR '' STR ''2024-12-17STR '' 24
       STR ''https://www.vixra.org/pdf/2412.0103v1.pdfSTR ''
       STR ''viXra:2412.0103v1STR ''
       STR ''2024 consolidated predecessorSTR '',
     Source_Record STR ''S08STR ''
       STR ''Problem Theory and Application to the P vs NP ProblemSTR ''
       STR ''Theophilus AgamaSTR '' STR ''2026-06-25STR '' 33
       STR ''https://www.vixra.org/pdf/2412.0103v2.pdfSTR ''
       STR ''viXra:2412.0103v2; Academia DOI 10.13140/RG.2.2.35010.34244STR ''
       STR ''2026 revised consolidated manuscriptSTR '']"

fun nonempty_record :: "source_record ⇒ bool" where
  "nonempty_record (Source_Record i t a d p u l r) ⟷
     t ≠ 0 ∧ a ≠ 0 ∧ d ≠ 0 ∧ p > 0 ∧
     u ≠ 0 ∧ l ≠ 0 ∧ r ≠ 0"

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