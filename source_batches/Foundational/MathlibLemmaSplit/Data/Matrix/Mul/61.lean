import Mathlib

lemma vecMul_eq_zero_iff [NonUnitalSemiring α] [Fintype m]
    (A : Matrix m n α) :
    (∀ v, v ᵥ* A = 0) ↔ A = 0 := by
  sorry
