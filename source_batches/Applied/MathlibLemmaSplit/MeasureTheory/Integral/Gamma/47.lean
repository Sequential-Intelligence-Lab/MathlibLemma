import Mathlib

/-- A bound on the real Gamma function via Stirling-like inequality (weak). -/
lemma Real.Gamma_le_pow_mul_exp
    {x : ℝ} (hx : 1 ≤ x) :
    Real.Gamma x ≤ x ^ (x - 1 / 2) * Real.exp (-x) := by
  sorry
