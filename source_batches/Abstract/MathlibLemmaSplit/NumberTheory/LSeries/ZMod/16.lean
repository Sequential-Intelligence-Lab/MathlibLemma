import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma completedHurwitzZetaEven_eq_zero_of_half_int (a : AddCircle 1) (k : ℤ) :
    completedHurwitzZetaEven a (k + (1 / 2 : ℂ)) = 0 := by
  sorry
