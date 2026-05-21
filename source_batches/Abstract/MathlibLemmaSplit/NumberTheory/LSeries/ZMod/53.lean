import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.LFunction_nonzero_real_gt_1 {N : ℕ} [NeZero N]
    (Φ : ZMod N → ℂ) (s : ℝ) (hs : 1 < s) (hpos : ∀ n, 0 ≤ (Φ n).re)
    (hpos0 : ∃ n, 0 < (Φ n).re) :
    ZMod.LFunction Φ s ≠ 0 := by
  sorry

/-! ### Miscellaneous analytic number theory style lemmas -/
