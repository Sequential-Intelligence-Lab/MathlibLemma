import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma hurwitzZeta_periodic_int (a : ℂ) (s : ℂ) :
    Function.Periodic (fun z : ℂ ↦ hurwitzZeta (z + a) s) 1 := by
  sorry
