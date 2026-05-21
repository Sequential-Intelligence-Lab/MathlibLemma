import Mathlib

lemma deriv_eq_zero_ae_of_constantOn_Icc {f : ℝ → ℝ} {a b : ℝ}
    (hab : a < b)
    (hconst : ∀ᵐ x ∂(Filter.restrict (Set.Icc a b) Filter.volume), f x = f a)
    (hfd : DifferentiableOn ℝ f (Set.Icc a b)) :
    ∀ᵐ x ∂(Filter.restrict (Set.Ioo a b) Filter.volume), deriv f x = 0 := by
  sorry
