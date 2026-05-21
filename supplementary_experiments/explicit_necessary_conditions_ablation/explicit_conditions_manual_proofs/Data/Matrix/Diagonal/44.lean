import Mathlib

lemma diag_updateRow_ne' {α : Type _} [Zero α] {n : Type _} [DecidableEq n]
    (A : Matrix n n α) {i j : n} (h : j ≠ i) (r : n → α) :
    Matrix.diag (A.updateRow i r) j = A j j := by
  simp [Matrix.diag, Matrix.updateRow_ne h]
