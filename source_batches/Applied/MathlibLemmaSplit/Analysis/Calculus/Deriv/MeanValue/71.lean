import Mathlib

lemma deriv_le_of_convex_majorant {f g : ℝ → ℝ} {a b : ℝ}
    (hfg : ∀ x ∈ Set.Icc a b, f x ≤ g x)
    (hfC : ContinuousOn f (Set.Icc a b))
    (hgC : ContinuousOn g (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b))
    (hgd : DifferentiableOn ℝ g (Set.Ioo a b)) :
    ∀ x ∈ Set.Ioo a b, deriv f x ≤ deriv g x := by
  sorry
