import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 28. Fubini-like lemma for line differentiability along almost every direction
lemma LipschitzWith.ae_forall_lineDifferentiableAt_sphere
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    {f : E → ℝ} {C : ℝ≥0}
    [IsAddHaarMeasure (Measure.addHaar E)]
    (hf : LipschitzWith C f) :
    (Measure.sphere (0 : E) 1).ae (fun v : E =>
      ∀ᵐ x ∂(Measure.addHaar E), LineDifferentiableAt ℝ f x v) := by
  sorry
