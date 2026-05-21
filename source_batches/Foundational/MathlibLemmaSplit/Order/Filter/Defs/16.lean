import Mathlib

lemma Filter.mem_sInf_iff {α} {S : Set (Filter α)} {s : Set α} :
    s ∈ sInf S ↔ ∃ T ⊆ S, Finite T ∧ s ∈ sSup T := by
  sorry
