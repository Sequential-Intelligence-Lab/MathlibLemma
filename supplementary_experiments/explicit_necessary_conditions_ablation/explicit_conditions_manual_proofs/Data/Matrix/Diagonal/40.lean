import Mathlib

lemma diag_map_ringHom
  {α β n} [Fintype n] [DecidableEq n] [Semiring α] [Semiring β]
  (f : α →+* β) (A : Matrix n n α) :
  Matrix.diag (A.map f) = fun i => f (Matrix.diag A i) := by
  simpa using (Matrix.diag_map (f := f) (A := A))
