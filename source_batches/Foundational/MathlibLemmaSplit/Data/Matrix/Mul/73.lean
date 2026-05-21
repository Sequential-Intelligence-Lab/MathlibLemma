import Mathlib

lemma dotProduct_mulVec_mulVec [NonUnitalSemiring α]
    [Fintype n] [Fintype m]
    (A : Matrix m n α) (v w : n → α) :
    (A *ᵥ v) ⬝ᵥ (A *ᵥ w) =
      v ⬝ᵥ (Aᵀ * A *ᵥ w) := by
  sorry
