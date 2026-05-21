import Mathlib

lemma IsPowMul.map_one_eq_one_or_zero {R : Type*} [Monoid R]
    {f : R → ℝ} (hf : IsPowMul f) :
    f 1 = 0 ∨ f 1 = 1 := by
  sorry
