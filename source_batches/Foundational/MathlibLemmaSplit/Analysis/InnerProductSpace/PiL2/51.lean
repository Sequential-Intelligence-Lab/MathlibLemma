import Mathlib

lemma OrthonormalBasis.equiv_isUnit_det (b b' : OrthonormalBasis ι 𝕜 E) :
    IsUnit (Matrix.det (b.toBasis.toMatrix b'.toBasis)) := by
  sorry
