import Mathlib

lemma mulVec_comp [NonUnitalNonAssocSemiring α] [Fintype n] [Fintype o]
    (A : Matrix m n α) (B : Matrix n o α) (v : o → α) :
    (A * B) *ᵥ v = A *ᵥ (B *ᵥ v) := by
  sorry
