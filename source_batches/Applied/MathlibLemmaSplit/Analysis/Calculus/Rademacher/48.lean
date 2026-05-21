import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 49. Approximate differentiability of Lipschitz functions at almost every point
lemma LipschitzWith.ae_hasApproxFDerivAt
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    {f : E → F} {C : ℝ≥0} (hf : LipschitzWith C f) :
    ∀ᵐ x ∂(Measure.addHaar E), ∃ L : E →L[ℝ] F,
      Filter.Tendsto (fun h : E => ‖f (x + h) - f x - L h‖ / ‖h‖)
        (𝓝[≠] 0) (𝓝 0) := by
  sorry
