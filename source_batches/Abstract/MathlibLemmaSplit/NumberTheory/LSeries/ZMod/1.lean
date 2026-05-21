import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma Complex.hasDerivAt_cpow_const {z s : ℂ} (hz : z ≠ 0) (hs : s ∉ ℤ) :
    HasDerivAt (fun w : ℂ ↦ w ^ s) (s * z ^ (s - 1)) z := by
  sorry
