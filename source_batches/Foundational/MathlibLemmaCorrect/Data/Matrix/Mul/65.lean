import Mathlib

lemma vecMul_mul_basis [NonAssocSemiring α] [Fintype n] [DecidableEq n]
    (A B : Matrix n n α) (i : n) :
    (Pi.single i 1 : n → α) ᵥ* (A * B)
      = ((Pi.single i 1) ᵥ* A) ᵥ* B := by
  sorry
