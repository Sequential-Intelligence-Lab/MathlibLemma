import Mathlib

lemma exists_deriv_eq_slope_closedInterval {f : ℝ → ℝ} {a b : ℝ}
    (hab : a ≤ b) (hf : ContinuousOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∃ c ∈ Set.Icc a b, deriv f c = (f b - f a) / (b - a + 1) := by
  sorry
