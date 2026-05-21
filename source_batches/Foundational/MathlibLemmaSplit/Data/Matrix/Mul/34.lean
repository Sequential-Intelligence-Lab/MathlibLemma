import Mathlib

lemma dotProduct_mulVec_row [Fintype n] [NonUnitalSemiring α]
    (A : Matrix m n α) (v : n → α) (i : m) :
    (A *ᵥ v) i = A.row i ⬝ᵥ v := by
  sorry
