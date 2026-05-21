import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 41. Existence of approximate differential for Lipschitz scalar function
lemma LipschitzWith.ae_hasApproxDerivAt
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    {f : E → ℝ} {C : ℝ≥0} (hf : LipschitzWith C f) :
    ∀ᵐ x ∂(Measure.addHaar E), ∃ L : E →L[ℝ] ℝ,
      Filter.Tendsto (fun h : E => ‖f (x + h) - f x - L h‖ / ‖h‖)
        (𝓝[≠] 0) (𝓝 0) := by
  sorry
