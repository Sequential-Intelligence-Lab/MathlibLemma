import Mathlib

/-- A monotonicity lemma in the exponent parameter `q` for the Gamma-type integral. -/
lemma Real.integral_rpow_mul_exp_neg_rpow_mono_in_q
    {p q₁ q₂ : ℝ}
    (hp : 0 < p) (hq₁ : -1 < q₁) (hq₂ : -1 < q₂) (hle : q₁ ≤ q₂) :
    ∫ x in Set.Ioi (0 : ℝ), x ^ q₁ * Real.exp (-(x ^ p)) ≤
      ∫ x in Set.Ioi (0 : ℝ), x ^ q₂ * Real.exp (-(x ^ p)) := by
  sorry
