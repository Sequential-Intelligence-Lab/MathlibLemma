import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma hurwitzZeta_real_symm {x s : ℝ} (hx : 0 < x) (hs : 1 < s) :
    hurwitzZeta (x : ℂ) (s : ℂ) = hurwitzZeta ((1 - x) : ℂ) (s : ℂ) := by
  sorry
