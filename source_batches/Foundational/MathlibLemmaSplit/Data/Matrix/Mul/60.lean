import Mathlib

lemma mulVec_eq_zero_iff [NonUnitalSemiring α] [Fintype n]
    (A : Matrix m n α) :
    (∀ v, A *ᵥ v = 0) ↔ A = 0 := by
  sorry
