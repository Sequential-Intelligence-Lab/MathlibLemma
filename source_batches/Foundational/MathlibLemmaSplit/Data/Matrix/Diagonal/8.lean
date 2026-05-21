import Mathlib

lemma diagonal_comp [Zero α] [DecidableEq n] {d : n → α} {e : m → n} :
    diagonal (d ∘ e) = (diagonal d).submatrix e e := by
  sorry
