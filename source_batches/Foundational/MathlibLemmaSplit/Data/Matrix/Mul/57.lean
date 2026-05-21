import Mathlib

lemma vecMul_vecMul_eq_dotProduct [NonUnitalSemiring α] [Fintype m] [Fintype n]
    (A : Matrix m n α) (v w : m → α) :
    v ⬝ᵥ (w ᵥ* A) = (Aᵀ *ᵥ v) ⬝ᵥ w := by
  sorry
