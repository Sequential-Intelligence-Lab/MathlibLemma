import Mathlib

/-- The Newton map is compatible with truncation of power series expansions at a simple root. -/
lemma Polynomial.newtonMap_trunc_powerSeries
    (P : ℚ[X]) (r : ℚ)
    (hr : aeval r P = 0)
    (hderiv : aeval r (Polynomial.derivative P) ≠ 0) :
    ∃ (N : ℕ), ∀ n ≥ N, (P.newtonMap^[n] r) = r := by
  sorry
