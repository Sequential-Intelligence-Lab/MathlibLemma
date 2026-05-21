import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.LFunction_convexity_bound {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (s : ℂ)
    (hs : 0 ≤ s.re ∧ s.re ≤ 1) :
    ‖ZMod.LFunction Φ s‖ ≤
      (N : ℝ) ^ (1/2) * (‖s‖ + 2) ^ (1 - s.re) := by
  sorry

/-! ### Integration / Mellin transform and L-functions -/
