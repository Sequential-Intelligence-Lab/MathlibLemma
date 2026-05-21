import Mathlib

lemma vecMul_single_coord [NonUnitalNonAssocSemiring α] [Fintype m] [DecidableEq m]
    (A : Matrix m n α) (i : m) (x : α) :
    (Pi.single i x : m → α) ᵥ* A =
      x • A.row i := by
  sorry
