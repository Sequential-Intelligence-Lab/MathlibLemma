import Mathlib

lemma vecMul_stdBasis [NonAssocSemiring α] [Fintype m] [DecidableEq m]
    (A : Matrix m n α) (i : m) :
    (Pi.single i 1 : m → α) ᵥ* A = A.row i := by
  sorry
