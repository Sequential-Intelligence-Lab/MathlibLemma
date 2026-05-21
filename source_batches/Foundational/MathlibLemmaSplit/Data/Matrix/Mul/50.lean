import Mathlib

lemma mulVec_map_mulVec [NonUnitalNonAssocSemiring α] [NonUnitalNonAssocSemiring β]
    [Fintype n] (f : α →+* β) (A : Matrix m n α) (v : n → α) :
    (A.map f) *ᵥ (fun i => f (v i)) = fun i => f ((A *ᵥ v) i) := by
  sorry
