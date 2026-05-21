import Mathlib

lemma diagonal_eq_scalar_iff
    [Semiring α] [DecidableEq n] [Fintype n]
    (d : n → α) (a : α) :
    Matrix.diagonal d = Matrix.scalar n a ↔ ∀ i, d i = a := by
  constructor
  · intro h i
    simpa [Matrix.scalar, Matrix.diag] using congrArg (fun M => Matrix.diag M i) h
  · intro h
    ext i j
    by_cases hij : i = j
    · subst hij
      simp [Matrix.scalar, h]
    · simp [Matrix.diagonal_apply_ne _ hij, Matrix.scalar, hij]
