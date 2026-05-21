import Mathlib

lemma diag_scalar [Semiring α] (n : Type*) [Fintype n] [DecidableEq n] (a : α) :
    Matrix.diag (Matrix.scalar n a) = fun _ : n => a := by
  funext i
  -- `Matrix.diag` is definitionally `fun i => M i i`, so:
  -- goal becomes `(Matrix.scalar n a) i i = a`
  simpa using Matrix.scalar_apply_eq (n := n) (a := a) (i := i)