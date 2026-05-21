import Mathlib

lemma EuclideanSpace.eq_of_inner_single_eq {ι : Type*} [Fintype ι] [DecidableEq ι]
    {x y : EuclideanSpace 𝕜 ι}
    (h : ∀ i, ⟪EuclideanSpace.single i (1 : 𝕜), x⟫ = ⟪EuclideanSpace.single i (1 : 𝕜), y⟫) :
    x = y := by
  sorry
