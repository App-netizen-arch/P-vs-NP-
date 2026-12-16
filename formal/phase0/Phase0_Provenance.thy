theory Phase0_Provenance
  imports Main
begin

text ‹
  Phase 0 formalizes source-provenance bookkeeping only.
  It intentionally makes no mathematical assumptions about problem spaces,
  resolution complexity, verification complexity, topology, isotopes, P, or NP.
›

datatype source_id = S01 | S02 | S03 | S04 | S05 | S06 | S07 | S08

record source_record =
  sid :: source_id
  title :: string
  author :: string
  source_url :: string
  research_role :: string

definition source_inventory :: "source_record list" where
  "source_inventory =
    [⦇sid = S01, title = ''On the Theory of Problems and Their Solution Spaces'',
       author = ''Theophilus Agama'',
       source_url = ''https://www.scienceopen.com/hosted-document?doi=10.14293/111.000/000051.v1'',
       research_role = ''Foundational problem and solution spaces''⦈,
     ⦇sid = S02, title = ''On the Topology of Problems and Their Solutions'',
       author = ''Theophilus Agama'',
       source_url = ''https://www.scienceopen.com/hosted-document?doi=10.14293/111.000/000058.v1'',
       research_role = ''Separability and quotient spaces''⦈,
     ⦇sid = S03, title = ''On the Time Complexity of Problem and Solution Spaces'',
       author = ''Theophilus Agama'',
       source_url = ''https://www.vixra.org/pdf/2409.0036v1.pdf'',
       research_role = ''Resolution and verification complexity''⦈,
     ⦇sid = S04, title = ''Analysis on the Topology of Problem Spaces'',
       author = ''Theophilus Agama'',
       source_url = ''https://vixra.org/pdf/2410.0112v1.pdf'',
       research_role = ''Topological constructions''⦈,
     ⦇sid = S05, title = ''On Maps Between Problem and Solution Spaces'',
       author = ''Theophilus Agama'',
       source_url = ''https://www.vixra.org/pdf/2412.0001v1.pdf'',
       research_role = ''Maps and isotope framework''⦈,
     ⦇sid = S06, title = ''A Progress on the P vs NP Problem'',
       author = ''Theophilus Agama'',
       source_url = ''https://vixra.org/pdf/2412.0121v1.pdf'',
       research_role = ''Target manuscript''⦈,
     ⦇sid = S07, title = ''Problem Theory'',
       author = ''Theophilus Agama'',
       source_url = ''https://vixra.org/pdf/2412.0103v1.pdf'',
       research_role = ''2024 consolidated predecessor''⦈,
     ⦇sid = S08, title = ''Problem Theory and Application to the P vs NP Problem'',
       author = ''Theophilus Agama'',
       source_url = ''https://www.academia.edu/165595257/PROBLEM_THEORY_AND_APPLICATION_TO_THE_P_VS_NP_PROBLEM'',
       research_role = ''2026 consolidated manuscript''⦈]"

definition nonempty_record :: "source_record ⇒ bool" where
  "nonempty_record r ⟷
     title r ≠ [] ∧ author r ≠ [] ∧ source_url r ≠ [] ∧ research_role r ≠ []"

definition unique_source_ids :: "source_record list ⇒ bool" where
  "unique_source_ids rs ⟷ distinct (map sid rs)"

definition well_formed_inventory :: "source_record list ⇒ bool" where
  "well_formed_inventory rs ⟷
     unique_source_ids rs ∧ (∀r ∈ set rs. nonempty_record r)"

lemma source_inventory_has_eight_records:
  "length source_inventory = 8"
  unfolding source_inventory_def by simp

lemma source_inventory_ids_are_unique:
  "unique_source_ids source_inventory"
  unfolding unique_source_ids_def source_inventory_def by simp

lemma source_inventory_records_are_nonempty:
  "∀r ∈ set source_inventory. nonempty_record r"
  unfolding source_inventory_def nonempty_record_def by simp

theorem source_inventory_is_well_formed:
  "well_formed_inventory source_inventory"
  unfolding well_formed_inventory_def
  using source_inventory_ids_are_unique
        source_inventory_records_are_nonempty
  by simp

end
