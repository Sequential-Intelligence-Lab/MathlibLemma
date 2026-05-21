import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 29. Strong measurability of (x, v) ↦ lineDeriv f x v for Lipschitz scalar f
lemma aestronglyMeasurable_lineDeriv_prod
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    {f : E → ℝ} {C : ℝ≥0} (hf : LipschitzWith C f) :
    AEStronglyMeasurable (fun p : E × E => lineDeriv ℝ f p.1 p.2)
      (Measure.addHaar E × Measure.addHaar E) := by
  sorry
