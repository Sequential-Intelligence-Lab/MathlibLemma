import Mathlib

lemma vecMul_map_vecMul [NonUnitalNonAssocSemiring α] [NonUnitalNonAssocSemiring β]
    [Fintype m] (f : α →+* β) (A : Matrix m n α) (v : m → α) :
    (fun i => f (v i)) ᵥ* (A.map f) = fun i => f ((v ᵥ* A) i) := by
  sorry
