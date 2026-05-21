import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma Complex.gamma_stirling_bound {z : ℂ}
    (hz : 1 ≤ z.re) :
    ‖Γ z‖ ≤ (2 * π) ^ (1/2 : ℝ) * ‖z‖ ^ (z.re - 1/2) * Real.exp (-z.re) := by
  sorry
