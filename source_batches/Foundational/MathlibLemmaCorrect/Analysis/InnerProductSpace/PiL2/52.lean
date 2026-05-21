import Mathlib

lemma OrthonormalBasis.equiv_det_abs_eq_one_real
    (b b' : OrthonormalBasis ι ℝ F) :
    ‖Matrix.det (b.toBasis.toMatrix b'.toBasis)‖ = 1 := by
  sorry
