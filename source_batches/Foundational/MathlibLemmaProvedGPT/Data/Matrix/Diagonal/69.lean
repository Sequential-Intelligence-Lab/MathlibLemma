import Mathlib

open Matrix

lemma diag_diagonal_map
    {m : Type _} [DecidableEq m] [Fintype m]
    {α β : Type _} [Zero α] [Zero β]
    (f : α → β) (hf : f 0 = 0) (d : m → α) :
    Matrix.diag ((Matrix.diagonal d).map f) = fun i : m => f (d i) := by
  funext i
  -- `Matrix.diag A i` is just `A i i`.
  -- Then `(Matrix.diagonal d).map f` at `(i, i)` is `f ((Matrix.diagonal d) i i)`,
  -- and `(Matrix.diagonal d) i i = d i`.
  simp [Matrix.diag, Matrix.map_apply, Matrix.diagonal]