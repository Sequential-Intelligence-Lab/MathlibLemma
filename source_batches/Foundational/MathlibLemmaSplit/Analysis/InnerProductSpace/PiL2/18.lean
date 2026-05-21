import Mathlib

lemma EuclideanSpace.norm_le_of_forall_inner_le {ι : Type*} [Fintype ι]
    {x y : EuclideanSpace 𝕜 ι}
    (h : ∀ z, ‖⟪x, z⟫‖ ≤ ‖⟪y, z⟫‖) :
    ‖x‖ ≤ ‖y‖ := by
  sorry
