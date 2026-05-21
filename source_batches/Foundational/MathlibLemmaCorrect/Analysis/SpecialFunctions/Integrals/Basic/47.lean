import Mathlib

lemma integral_comp_affine_neg (a b c d : ℝ) (hc : c ≠ 0) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume (c * a + d) (c * b + d)) :
    ∫ x in b..a, f (c * x + d) = (1 / c) * ∫ u in c * b + d..c * a + d, f u := by
  sorry
