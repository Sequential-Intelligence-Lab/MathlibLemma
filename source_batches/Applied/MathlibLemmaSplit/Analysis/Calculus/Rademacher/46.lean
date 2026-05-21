import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 47. Bound of gradient of distance-to-set function by 1 almost everywhere
lemma norm_fderiv_dist_toSet_le_one_ae
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    (s : Set E) (hs : IsClosed s) :
    ∀ᵐ x ∂(Measure.addHaar E), ‖fderiv ℝ (fun y => dist y s) x‖ ≤ 1 := by
  sorry
