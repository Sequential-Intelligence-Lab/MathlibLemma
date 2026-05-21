import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma completedCosZeta_conj (a s : ℂ) :
    completedCosZeta (Complex.conj a) (Complex.conj s) =
      Complex.conj (completedCosZeta a s) := by
  sorry
