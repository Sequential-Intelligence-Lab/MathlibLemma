import Mathlib

lemma Filter.le_sSup_iff {α} (S : Set (Filter α)) (f : Filter α) :
    f ≤ sSup S ↔ ∀ s ∈ sSup S, s ∈ f := by
  sorry
