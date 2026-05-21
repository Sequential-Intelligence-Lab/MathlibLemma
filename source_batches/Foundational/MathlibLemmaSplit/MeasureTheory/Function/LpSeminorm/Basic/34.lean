import Mathlib

lemma eLpNorm_zero_iff_support_null {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {f : α → E} {p : ℝ≥0∞}
    (hp : p ≠ 0) (hfm : AEStronglyMeasurable f μ) :
    eLpNorm f p μ = 0 ↔ μ (Function.support f) = 0 := by
  sorry
