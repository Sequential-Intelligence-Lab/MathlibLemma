import Mathlib

lemma dotProduct_isSymm_vecMul [Fintype n] [NonUnitalSemiring α]
    (A : Matrix n n α) (hA : Aᵀ = A) (v w : n → α) :
    v ⬝ᵥ (w ᵥ* A) = (v ᵥ* A) ⬝ᵥ w := by
  sorry
