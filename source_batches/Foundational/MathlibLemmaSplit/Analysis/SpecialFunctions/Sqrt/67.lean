import Mathlib

lemma sqrt_preimage_Ici (s : Set ℝ) :
    Real.sqrt ⁻¹' (s ∩ Set.Ici 0) = {x | 0 ≤ x ∧ √x ∈ s} := by
  sorry
