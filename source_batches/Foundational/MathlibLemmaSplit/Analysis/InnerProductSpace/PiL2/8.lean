import Mathlib

lemma EuclideanSpace.norm_single_eq_abs {ι : Type*} [Fintype ι] [DecidableEq ι]
    (i : ι) (a : 𝕜) :
    ‖EuclideanSpace.single i a‖ = ‖a‖ := by
  sorry
