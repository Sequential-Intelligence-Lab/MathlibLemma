import Mathlib

lemma mulVec_transpose_mulVec [NonUnitalCommSemiring α]
    [Fintype n] [Fintype m]
    (A : Matrix m n α) (v : n → α) :
    Aᵀ *ᵥ v = v ᵥ* A := by
  sorry
