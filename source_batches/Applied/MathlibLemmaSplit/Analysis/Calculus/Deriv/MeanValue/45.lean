import Mathlib

lemma deriv_nonneg_of_convexOn {f : ℝ → ℝ} {a b : ℝ}
    (hf : ConvexOn ℝ (Set.Icc a b) f)
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∀ x ∈ Set.Ioo a b, deriv f x ≥ (f x - f a) / (x - a + 1) := by
  sorry
