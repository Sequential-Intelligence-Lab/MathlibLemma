import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 91. Rademacher's theorem for vector-valued Lipschitz maps with values in L^p
lemma LipschitzWith.ae_differentiableAt_into_Lp
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] [IsAddHaarMeasure (Measure.addHaar E)]
    {α : Type*} [MeasurableSpace α] {p : ℝ≥0∞} (μ : Measure α)
    {C : ℝ≥0} {f : E → Lp ℝ μ p}
    (hf : LipschitzWith C f) :
    ∀ᵐ x ∂(Measure.addHaar E), DifferentiableAt ℝ f x := by
  sorry
