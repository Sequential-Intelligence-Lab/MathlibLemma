import Mathlib

lemma vecMul_transpose_vecMul [NonUnitalCommSemiring α]
    [Fintype n] [Fintype m]
    (A : Matrix m n α) (v : m → α) :
    v ᵥ* Aᵀ = A *ᵥ v := by
  sorry
