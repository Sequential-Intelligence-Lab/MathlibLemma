import Mathlib


/-!  Brainstormed candidate lemmas for future mathlib extensions.
These are *not* proved; all lemmas end with `by sorry`.
-/

/-! ### General analytic / meromorphic function lemmas -/
lemma ZMod.stdAddChar_isUnit (N : ℕ) [NeZero N] :
    IsUnit (ZMod.stdAddChar (N := N)) := by
  sorry
