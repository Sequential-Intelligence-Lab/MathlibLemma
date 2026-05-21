import Mathlib

lemma diag_submatrix' (A : Matrix m m α) (e : n → m) :
    diag (A.submatrix e e) = diag A ∘ e := by
  sorry
