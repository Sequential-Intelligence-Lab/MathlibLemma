import Mathlib

lemma diag_conjTranspose [Semiring α] [StarSemiring α] (A : Matrix n n α) :
    diag Aᴴ = fun i => star (A i i) := by
  sorry
