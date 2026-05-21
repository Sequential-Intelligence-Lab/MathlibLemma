import Mathlib

lemma Basis.toMatrix_basisFun_mul_toMatrix
  {ι : Type*} {R : Type*} [CommSemiring R]
  (b : Basis ι R (ι → R)) (A : Matrix ι ι R) :
  (Pi.basisFun R ι).toMatrix b ⬝ A =
    Matrix.of fun i j ↦ (b.repr (A.col j)) i := by
  sorry
