import Mathlib

lemma diag_submatrix_diagonal [Zero α] [DecidableEq m] [DecidableEq l] (d : m → α) (e : l → m)
    (he : Function.Injective e) :
    diag ((diagonal d).submatrix e e) = d ∘ e := by
  sorry
