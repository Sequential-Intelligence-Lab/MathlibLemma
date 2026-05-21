import Mathlib

lemma mulVec_linear [NonUnitalNonAssocSemiring α] [Fintype n]
    (A : Matrix m n α) :
    IsLinearMap α (fun v : n → α => A *ᵥ v) := by
  sorry
