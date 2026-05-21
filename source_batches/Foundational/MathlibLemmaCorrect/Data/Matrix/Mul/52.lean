import Mathlib

lemma mulVec_stdBasis [NonAssocSemiring α] [Fintype n] [DecidableEq n]
    (A : Matrix m n α) (j : n) :
    A *ᵥ (Pi.single j 1 : n → α) = A.col j := by
  sorry
