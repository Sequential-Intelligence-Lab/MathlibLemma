import Mathlib

lemma vecMul_eq_vecMul_iff [NonUnitalNonAssocSemiring α] [Fintype m]
    (A B : Matrix m n α) :
    (∀ v, v ᵥ* A = v ᵥ* B) ↔ A = B := by
  sorry
