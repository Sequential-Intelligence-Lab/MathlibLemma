import Mathlib

/-- An expression for `Gamma (k/p)` in terms of an integral of a monomial times an exponential. -/
lemma Real.Gamma_fractional_moment_integral
    {p k : ℝ} (hp : 0 < p) (hk : 0 < k) :
    Real.Gamma (k / p) =
      p / k * ∫ x in Set.Ioi (0 : ℝ), x ^ (k / p - 1) * Real.exp (-(x : ℝ)) := by
  sorry
