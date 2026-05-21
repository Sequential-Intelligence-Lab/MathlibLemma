import Mathlib

lemma OrthonormalBasis.equiv_det_eq_one_or_neg_one_real
    (b b' : OrthonormalBasis ι ℝ F) :
    Matrix.det (b.toBasis.toMatrix b'.toBasis) = 1 ∨
      Matrix.det (b.toBasis.toMatrix b'.toBasis) = -1 := by
  sorry
