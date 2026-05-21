import Mathlib

lemma vecMul_linear [NonUnitalNonAssocSemiring α] [Fintype m]
    (A : Matrix m n α) :
    IsLinearMap α (fun v : m → α => v ᵥ* A) := by
  sorry
