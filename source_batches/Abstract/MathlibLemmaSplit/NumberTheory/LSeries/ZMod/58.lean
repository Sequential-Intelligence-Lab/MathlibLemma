import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma sinZeta_odd_in_a (a s : ℂ) :
    sinZeta (-a) s = - sinZeta a s := by
  sorry
