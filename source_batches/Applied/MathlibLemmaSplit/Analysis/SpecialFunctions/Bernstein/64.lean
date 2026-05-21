import Mathlib

-- 65. A lemma regarding coercion from `I` to `ℝ` in integration
lemma integral_over_Icc01_coe
    (f : I → ℝ) :
    ∫ x in Set.Icc (0 : ℝ) 1, f ⟨x.1, by
      exact ⟨x.property.1, x.property.2⟩⟩
      = ∫ x : I, f x := by
  sorry
