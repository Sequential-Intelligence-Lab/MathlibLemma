import Mathlib

lemma diag_reindex (e : n ≃ n) (A : Matrix n n α) :
    diag (A.reindex e e) = diag A ∘ e.symm := by
  sorry
