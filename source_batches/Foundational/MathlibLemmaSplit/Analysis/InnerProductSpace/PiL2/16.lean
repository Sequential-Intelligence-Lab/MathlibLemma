import Mathlib

lemma EuclideanSpace.norm_eq_sum_inner_single {ι : Type*} [Fintype ι] [DecidableEq ι]
    (x : EuclideanSpace 𝕜 ι) :
    ‖x‖ ^ 2 = ∑ i, ‖⟪EuclideanSpace.single i (1 : 𝕜), x⟫‖ ^ 2 := by
  sorry
