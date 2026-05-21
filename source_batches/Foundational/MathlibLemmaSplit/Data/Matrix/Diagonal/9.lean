import Mathlib

lemma diagonal_reindex_equiv [Zero α] [DecidableEq n] (d : n → α) (e : n ≃ n) :
    (diagonal d).reindex e e = diagonal (d ∘ e.symm) := by
  sorry
