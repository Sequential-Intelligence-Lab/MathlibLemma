import Mathlib

lemma diag_map_mul [Semiring α] [Semiring β] (f : α →+* β) (A B : Matrix n n α) :
    diag ((A ⬝ B).map f) = f ∘ diag (A ⬝ B) := by
  sorry
