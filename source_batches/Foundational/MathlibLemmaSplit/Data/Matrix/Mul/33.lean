import Mathlib

lemma dotProduct_vecMul [Fintype m] [Fintype n]
    [NonUnitalSemiring α]
    (v w : m → α) (A : Matrix m n α) :
    v ⬝ᵥ (w ᵥ* A) = (Aᵀ *ᵥ v) ⬝ᵥ w := by
  sorry
