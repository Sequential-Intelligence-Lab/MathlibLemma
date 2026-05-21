import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma completedSinZeta_odd_in_a (a s : ℂ) :
    completedSinZeta (-a) s = - completedSinZeta a s := by
  sorry
