import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma LFunction_bounded_on_vertical_strip {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ)
    (σ₁ σ₂ T : ℝ) (hσ : σ₁ ≤ σ₂) :
    ∃ C : ℝ, 0 < C ∧
      ∀ z : ℂ, σ₁ ≤ z.re → z.re ≤ σ₂ → ‖z.im‖ ≤ T → ‖ZMod.LFunction Φ z‖ ≤ C := by
  sorry
