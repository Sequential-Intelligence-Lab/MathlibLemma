import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.completedLFunction_growth_on_vertical_line {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (σ : ℝ) :
    ∃ A B : ℝ, 0 < A ∧ 0 ≤ B ∧
      ∀ t : ℝ, ‖ZMod.completedLFunction Φ (σ + t * Complex.I)‖ ≤ A * (‖t‖ + 1) ^ B := by
  sorry
