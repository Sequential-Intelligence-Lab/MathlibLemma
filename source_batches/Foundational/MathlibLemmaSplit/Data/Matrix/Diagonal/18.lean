import Mathlib

lemma diag_mul_right [Semiring α] (A B : Matrix n n α) :
    diag (A ⬝ B) = fun i => ∑ j, A i j * B j i := by
  sorry
