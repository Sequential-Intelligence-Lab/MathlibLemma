import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 66. LipschitzWith implies differentiability almost everywhere in Sobolev sense
lemma LipschitzWith.ae_hasSobolevGradient
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] [IsAddHaarMeasure (Measure.addHaar E)]
    {f : E → ℝ} {C : ℝ≥0}
    (hf : LipschitzWith C f) :
    ∃ g : E → E, (g ∈ Measure.sobolevGrad f) := by
  sorry
