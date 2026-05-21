import Mathlib

lemma diag_diagonal_submatrix [Zero α] [DecidableEq m] (d : m → α) (e : n → m) :
    diag ((diagonal d).submatrix e e) = d ∘ e := by
  sorry
