import Mathlib

lemma integral_comp_affine (a b c d : ℝ) (f : ℝ → ℝ)
    (hf : IntervalIntegrable f volume (c * a + d) (c * b + d)) :
    ∫ x in a..b, f (c * x + d) = (1 / c) * ∫ u in c * a + d..c * b + d, f u := by
  sorry
