import Mathlib

lemma EuclideanSpace.orthogonal_standardBasis
    {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) :
    (𝕜 ∙ EuclideanSpace.single i (1 : 𝕜))ᗮ =
      {x : EuclideanSpace 𝕜 ι | x i = 0} := by
  sorry
