import Mathlib

lemma diagonal_reindex_embedding [Zero α] [DecidableEq n] (d : n → α) (e : n ↪ n) :
    (diagonal d).submatrix e e = diagonal (d ∘ e) := by
  sorry
