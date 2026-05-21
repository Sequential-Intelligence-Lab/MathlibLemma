import Mathlib

lemma dotProduct_vecMul_col [Fintype m] [NonUnitalSemiring α]
    (A : Matrix m n α) (v : m → α) (j : n) :
    (v ᵥ* A) j = v ⬝ᵥ A.col j := by
  sorry
