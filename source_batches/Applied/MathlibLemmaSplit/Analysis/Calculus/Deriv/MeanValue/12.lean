import Mathlib

lemma deriv_eq_slope_iff_linearOn_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b) :
    (∀ x ∈ Set.Ioo a b, deriv f x = (f b - f a) / (b - a)) ↔
      ∀ x ∈ Set.Icc a b, f x = f a + (x - a) * (f b - f a) / (b - a) := by
  sorry
