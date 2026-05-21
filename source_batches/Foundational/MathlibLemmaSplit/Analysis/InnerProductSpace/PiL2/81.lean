import Mathlib

lemma EuclideanSpace.orthogonal_singleton
    {n : Type*} [Fintype n]
    (x : EuclideanSpace 𝕜 n) :
    (𝕜 ∙ x)ᗮ = {y | ⟪x, y⟫ = 0} := by
  sorry
