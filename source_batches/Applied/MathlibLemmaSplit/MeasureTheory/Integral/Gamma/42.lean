import Mathlib

/-- A formula for the moment generating function of a Gamma-distributed random variable. -/
lemma Real.integral_mgf_gamma_like
    {k θ t : ℝ} (hk : 0 < k) (hθ : 0 < θ) (ht : t < 1 / θ) :
    ∫ x in Set.Ioi (0 : ℝ), x ^ (k - 1) * Real.exp (-x / θ) * Real.exp (t * x) =
      (1 - θ * t) ^ (-k) * Real.Gamma k := by
  sorry
