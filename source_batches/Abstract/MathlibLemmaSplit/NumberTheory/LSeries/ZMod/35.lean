import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.completedLFunction_real_on_real_even {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (hΦ : Φ.Even) :
    ∀ s : ℝ, (ZMod.completedLFunction Φ s).im = 0 := by
  sorry
