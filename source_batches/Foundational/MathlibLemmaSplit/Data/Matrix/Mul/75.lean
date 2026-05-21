import Mathlib

lemma dotProduct_isSymm_mulVec [Fintype n] [NonUnitalSemiring α]
    (A : Matrix n n α) (hA : Aᵀ = A) (v w : n → α) :
    (A *ᵥ v) ⬝ᵥ w = v ⬝ᵥ (A *ᵥ w) := by
  sorry
