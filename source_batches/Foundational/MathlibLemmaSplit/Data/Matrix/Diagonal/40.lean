import Mathlib

lemma diag_map_ringHom [Semiring α] [Semiring β] (f : α →+* β) (A : Matrix n n α) :
    diag (A.map f) = f ∘ diag A := by
  sorry
