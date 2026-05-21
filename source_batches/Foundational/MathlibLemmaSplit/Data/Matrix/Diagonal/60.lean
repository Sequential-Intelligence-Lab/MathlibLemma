import Mathlib

lemma diag_transpose_mul [Semiring α] (A : Matrix n n α) :
    diag (Aᵀ ⬝ A) = fun i => ∑ j, A j i * A j i := by
  sorry
