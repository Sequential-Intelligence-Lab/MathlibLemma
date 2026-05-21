import Mathlib

open Matrix

lemma diagonal_eq_zero_iff [Zero α] [DecidableEq n] {d : n → α} :
    Matrix.diagonal d = (0 : Matrix n n α) ↔ ∀ i, d i = 0 := by
  constructor
  · intro h i
    have := congrArg (fun M => M i i) h
    simpa using this
  · intro h
    ext i j
    by_cases hij : i = j
    · subst hij
      simpa [h i]
    · simp [Matrix.diagonal_apply_ne _ hij]
