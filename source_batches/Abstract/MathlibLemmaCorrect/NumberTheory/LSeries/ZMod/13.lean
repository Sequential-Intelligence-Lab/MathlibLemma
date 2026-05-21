import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma hurwitzZeta_conj (a s : ℂ) :
    hurwitzZeta (conj a) (conj s) = conj (hurwitzZeta a s) := by
  sorry
