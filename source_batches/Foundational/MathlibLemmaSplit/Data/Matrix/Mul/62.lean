import Mathlib

lemma mulVec_eq_mulVec_iff [NonUnitalNonAssocSemiring α] [Fintype n]
    (A B : Matrix m n α) :
    (∀ v, A *ᵥ v = B *ᵥ v) ↔ A = B := by
  sorry
