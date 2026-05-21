import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma expZeta_periodic_one (a s : ℂ) :
    expZeta (a + 1) s = expZeta a s := by
  sorry
