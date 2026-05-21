import Mathlib

lemma Filter.mem_sSup_iff {α} {S : Set (Filter α)} {s : Set α} :
    s ∈ sSup S ↔ ∀ f, f ∈ S → s ∈ f := by
  sorry
