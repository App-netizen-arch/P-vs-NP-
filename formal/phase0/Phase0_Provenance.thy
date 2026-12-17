theory Phase0_Provenance
  imports Main
begin

(*
  Phase 0 formalization boundary:
  This theory records a finite list of source identifiers and stable locators.
  Its lemmas check only that the recorded identifiers are distinct and that
  the target identifier is associated with the target archive locator.
  No theorem about P, NP, algorithms, or the truth of the manuscript is stated.
*)

datatype source_id =
    Target_Paper
  | Problem_Theory_Disambiguation
  | Topology_2023
  | Theory_2022
  | Time_Complexity_2024
  | Topology_Analysis_2024
  | Maps_2024

fun source_locator :: "source_id \\<Rightarrow> string" where
  "source_locator Target_Paper = ''https://vixra.org/abs/2412.0121''"
| "source_locator Problem_Theory_Disambiguation = ''https://vixra.org/abs/2412.0103''"
| "source_locator Topology_2023 = ''https://doi.org/10.14293/111.000/000058.v1''"
| "source_locator Theory_2022 = ''https://doi.org/10.14293/111.000/000051.v1''"
| "source_locator Time_Complexity_2024 = ''https://vixra.org/abs/2409.0036''"
| "source_locator Topology_Analysis_2024 = ''https://vixra.org/abs/2410.0112''"
| "source_locator Maps_2024 = ''https://vixra.org/abs/2412.0001''"

definition phase0_sources :: "source_id list" where
  "phase0_sources =
    [Target_Paper, Problem_Theory_Disambiguation, Topology_2023,
     Theory_2022, Time_Complexity_2024, Topology_Analysis_2024, Maps_2024]"

lemma phase0_source_inventory_complete:
  "length phase0_sources = 7"
  by (simp add: phase0_sources_def)

lemma phase0_source_locators_distinct:
  "distinct (map source_locator phase0_sources)"
  by (eval)

lemma target_source_locator:
  "source_locator Target_Paper = ''https://vixra.org/abs/2412.0121''"
  by simp

lemma disambiguation_source_locator:
  "source_locator Problem_Theory_Disambiguation = ''https://vixra.org/abs/2412.0103''"
  by simp

end
