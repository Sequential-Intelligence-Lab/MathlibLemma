import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma Complex.zeta_convexity_bound {s : ℂ} (hs : 0 ≤ s.re ∧ s.re ≤ 1) :
    ‖riemannZeta s‖ ≤
      (‖s‖ + 2) ^ (1 - s.re) := by
  sorry
