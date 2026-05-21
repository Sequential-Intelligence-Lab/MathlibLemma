import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma completedSinZeta_conj (a s : ℂ) :
    completedSinZeta (Complex.conj a) (Complex.conj s) =
      Complex.conj (completedSinZeta a s) := by
  sorry

/-! ### Connectedness / preconnectedness tricks -/
