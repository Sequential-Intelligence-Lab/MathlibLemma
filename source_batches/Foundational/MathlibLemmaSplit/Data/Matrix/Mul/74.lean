import Mathlib

lemma dotProduct_vecMul_vecMul [NonUnitalSemiring α]
    [Fintype n] [Fintype m]
    (A : Matrix m n α) (v w : m → α) :
    (v ᵥ* A) ⬝ᵥ (w ᵥ* A) =
      (Aᵀ *ᵥ v) ⬝ᵥ (Aᵀ *ᵥ w) := by
  sorry
