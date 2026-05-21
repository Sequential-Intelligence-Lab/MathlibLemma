import Mathlib

lemma mulVec_mul_basis [NonAssocSemiring α] [Fintype n] [DecidableEq n]
    (A B : Matrix n n α) (i : n) :
    (A * B) *ᵥ (Pi.single i 1 : n → α)
      = A *ᵥ (B *ᵥ (Pi.single i 1)) := by
  sorry
