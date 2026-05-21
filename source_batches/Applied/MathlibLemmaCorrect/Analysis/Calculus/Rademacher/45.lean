import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 46. Almost everywhere differentiability of distance to a convex closed set
lemma ae_differentiableAt_dist_toSet_convex
    {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    (s : Set E) (hs : Convex ℝ s) (hsc : IsClosed s) :
    ∀ᵐ x ∂(Measure.addHaar E), DifferentiableAt ℝ (fun y => dist y s) x := by
  sorry
