import Mathlib

/-- A Beta function rewritten directly as an integral over `(0,∞)` with Gamma kernel. -/
lemma Real.Beta_eq_integral_gamma_kernel
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b) :
    Real.Beta a b =
      ∫ t in Set.Ioi (0 : ℝ),
        t ^ (a - 1) * Real.exp (-t) *
        (∫ s in Set.Ioi (0 : ℝ), s ^ (b - 1) * Real.exp (-s))⁻¹ := by
  sorry
