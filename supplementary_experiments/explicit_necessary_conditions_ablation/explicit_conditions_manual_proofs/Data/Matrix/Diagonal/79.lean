import Mathlib

lemma diag_map_linear_fixed
    {α β : Type _} [Semiring α] [Semiring β]
    {n : Type _} [DecidableEq n]
    (f : α →+* β) (A : Matrix n n α) :
    Matrix.diag (A.map f) = fun i => f (A i i) := by
  simpa using (Matrix.diag_map (A := A) (f := f))
