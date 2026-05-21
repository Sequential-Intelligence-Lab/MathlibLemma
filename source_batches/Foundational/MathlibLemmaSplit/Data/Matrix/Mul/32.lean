import Mathlib

lemma dotProduct_mulVec [Fintype n] [Fintype m]
    [NonUnitalSemiring α]
    (A : Matrix m n α) (v w : n → α) :
    (A *ᵥ v) ⬝ᵥ w = v ⬝ᵥ (Aᵀ *ᵥ w) := by
  sorry
