import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma completedHurwitzZetaOdd_real_nonpos {x s : ℝ}
    (hx : 0 < x) (hs : 1 ≤ s) :
    (completedHurwitzZetaOdd (x : AddCircle 1) (s : ℂ)).re ≤ 0 := by
  sorry
