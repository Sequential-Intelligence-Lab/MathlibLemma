import Mathlib

lemma mulVec_mulVec_eq_dotProduct [NonUnitalSemiring α] [Fintype n] [Fintype m]
    (A : Matrix m n α) (v w : n → α) :
    (A *ᵥ v) ⬝ᵥ w = v ⬝ᵥ (Aᵀ *ᵥ w) := by
  sorry
