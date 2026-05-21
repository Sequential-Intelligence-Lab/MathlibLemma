import Mathlib

lemma diag_comp_diag [Zero α] (A : Matrix n n α) :
    diag (Matrix.diagonal (diag A)) = diag A := by
  sorry
