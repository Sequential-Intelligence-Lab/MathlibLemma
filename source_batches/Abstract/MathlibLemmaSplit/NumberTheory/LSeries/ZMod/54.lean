import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma expZeta_conj (a s : ℂ) :
    expZeta (Complex.conj a) (Complex.conj s) =
      Complex.conj (expZeta a s) := by
  sorry
