import Mathlib

lemma diagonal_eq_scalar_iff
    [Semiring α] [DecidableEq n] [Fintype n]
    (d : n → α) (a : α) :
    Matrix.diagonal d = Matrix.scalar n a ↔ ∀ i, d i = a := by
  constructor
  · intro h i
    -- Take the (i,i) entry of both sides
    have := congrArg (fun M => M i i) h
    -- Simplify both sides at (i,i)
    simpa [Matrix.diagonal, Matrix.scalar] using this
  · intro h
    -- Prove matrix equality by extensionality
    ext i j
    by_cases hij : i = j
    · subst hij
      -- On-diagonal entries use hypothesis h
      simpa [Matrix.diagonal, Matrix.scalar, h i]
    · -- Off-diagonal entries are both zero
      simp [Matrix.diagonal, Matrix.scalar, hij]