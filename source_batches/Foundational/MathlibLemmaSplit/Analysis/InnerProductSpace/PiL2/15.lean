import Mathlib

lemma EuclideanSpace.inner_standardBasis_right {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) (x : EuclideanSpace 𝕜 ι) :
    ⟪x, EuclideanSpace.basisFun ι 𝕜 i⟫ = conj (x i) := by
  sorry
