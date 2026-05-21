import Mathlib

lemma fresh_diag_updateColumn_self_fixed
    {α : Type _} [Zero α] {n : Type _} [Fintype n] [DecidableEq n]
    (A : Matrix n n α) (i : n) (c : n → α) :
    (Matrix.diag (Matrix.updateCol A i c)) i = c i := by
  simpa [Matrix.diag] using (Matrix.updateCol_self (M := A) (j := i) (c := c) (i := i))
