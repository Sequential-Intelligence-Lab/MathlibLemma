import Mathlib

lemma fresh_diag_updateCol_ne {α : Type _} [Zero α] {n : Type _} [Fintype n] [DecidableEq n]
    (A : Matrix n n α) {i j : n} (h : j ≠ i) (c : n → α) :
    Matrix.diag (A.updateCol i c) j = A j j := by
  simp [Matrix.diag, Matrix.updateCol_ne h]
