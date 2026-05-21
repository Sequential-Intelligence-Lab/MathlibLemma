import Mathlib

lemma deriv_nonpos_of_antitoneOn_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hmono : AntitoneOn f (Set.Icc a b))
    (hfd : DifferentiableOn ℝ f (Set.Ioo a b)) :
    ∀ᵐ x ∂(Filter.restrict (Set.Ioo a b) Filter.volume), deriv f x ≤ 0 := by
  sorry
