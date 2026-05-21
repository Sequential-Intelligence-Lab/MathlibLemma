import Mathlib

lemma deriv_nonpos_of_concaveOn {f : ℝ → ℝ} {a b : ℝ}
    (hf : ConcaveOn ℝ (Set.Icc a b) f)
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∀ x ∈ Set.Ioo a b, deriv f x ≤ (f b - f x) / (b - x + 1) := by
  sorry
