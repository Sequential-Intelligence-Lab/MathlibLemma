import Mathlib

open Matrix

lemma diag_diagonal_map
    {m : Type _} [DecidableEq m] [Fintype m]
    {α β : Type _} [Zero α] [Zero β]
    (f : α → β) (hf : f 0 = 0) (d : m → α) :
    Matrix.diag ((Matrix.diagonal d).map f) = fun i : m => f (d i) := by
  -- Extensionality on the index `i : m`
  ext i
  -- Unfold `diag`, `map`, and `diagonal` and simplify
  simp [Matrix.diag, Matrix.map, Matrix.diagonal]
