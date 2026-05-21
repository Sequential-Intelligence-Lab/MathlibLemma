import Mathlib

lemma vecMul_comp [NonUnitalNonAssocSemiring α] [Fintype n] [Fintype m]
    (v : l → α) (A : Matrix l m α) (B : Matrix m n α) :
    v ᵥ* (A * B) = (v ᵥ* A) ᵥ* B := by
  sorry
