import Mathlib

/-- Integrability of `x^q * (1 + x)^(-a)` near `+∞` under balancing conditions. -/
lemma Real.integrable_rpow_mul_inv_rpow_atTop
    {q a : ℝ} (h : a > q + 1) :
    IntegrableAtFilter (fun x : ℝ => x ^ q * (1 + x) ^ (-a)) Filter.atTop := by
  sorry
