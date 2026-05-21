import Mathlib

lemma fresh_diag_neg_eq {α n} [Fintype n] [DecidableEq n] [Neg α] [Zero α]
    (A : Matrix n n α) (i : n) :
    Matrix.diagonal (fun j => -A j j) i i = - A i i := by
  simp [Matrix.diagonal]
