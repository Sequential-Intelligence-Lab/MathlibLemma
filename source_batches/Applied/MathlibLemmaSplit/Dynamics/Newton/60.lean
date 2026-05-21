import Mathlib

/-- Over a p-adic field, Newton iteration for a polynomial satisfying Hensel's condition converges
with at least quadratic speed. -/
lemma Polynomial.newtonMap_padic_quadratic_convergence
    (p : ℕ) [Fact p.Prime] (K : Type*) [NontriviallyNormedField K]
    [IsROrC K] (P : K[X]) {x₀ r : K}
    (hr : aeval r P = 0)
    (hhensel : ‖aeval x₀ P‖ ≤ ‖aeval x₀ (Polynomial.derivative P)‖^2) :
    ∃ C > 0, ∀ n, ‖P.newtonMap^[n] x₀ - r‖ ≤ C * (‖P.newtonMap^[0] x₀ - r‖)^(2^n) := by
  sorry
