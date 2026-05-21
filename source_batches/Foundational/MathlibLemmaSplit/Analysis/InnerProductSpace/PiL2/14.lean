import Mathlib

lemma EuclideanSpace.inner_standardBasis_left {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) (x : EuclideanSpace 𝕜 ι) :
    ⟪EuclideanSpace.basisFun ι 𝕜 i, x⟫ = x i := by
  sorry
