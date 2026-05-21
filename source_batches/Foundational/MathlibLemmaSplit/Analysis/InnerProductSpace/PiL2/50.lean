import Mathlib

lemma OrthonormalBasis.isometryEquiv (b : OrthonormalBasis ι 𝕜 E) :
    Isometry (b.equiv (EuclideanSpace.basisFun ι 𝕜) (Equiv.refl ι)) := by
  sorry
