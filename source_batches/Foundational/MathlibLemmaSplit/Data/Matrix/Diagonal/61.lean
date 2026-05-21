import Mathlib

lemma diag_mul_transpose [Semiring α] (A : Matrix n n α) :
    diag (A ⬝ Aᵀ) = fun i => ∑ j, A i j * A i j := by
  sorry
