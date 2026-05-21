import Mathlib

universe u v

lemma vecMul_single_coord
    {α : Type u} {m n : Type v}
    [NonUnitalNonAssocSemiring α] [Fintype m] [DecidableEq m]
    (A : Matrix m n α) (i : m) (x : α) :
    Matrix.vecMul (Pi.single i x : m → α) A =
      x • A.row i := by
  ext j
  simp only [
    Matrix.vecMul,
    Matrix.row_apply,
    Pi.smul_apply,
    smul_eq_mul,
    single_dotProduct
  ]
