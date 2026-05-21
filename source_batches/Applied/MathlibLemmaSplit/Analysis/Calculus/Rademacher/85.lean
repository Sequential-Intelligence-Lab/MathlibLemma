import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 86. LipschitzWith on measurable set implies measurability of f
lemma LipschitzOnWith.aemeasurable
    {E F : Type*}
    [PseudoMetricSpace E] [MeasurableSpace E] [BorelSpace E]
    [PseudoMetricSpace F] [MeasurableSpace F] [BorelSpace F]
    {C : ℝ≥0} {f : E → F} {s : Set E}
    (hf : LipschitzOnWith C f s) (hs : MeasurableSet s) :
    AEMeasurable f (Measure.restrict (Measure.addHaar E) s) := by
  sorry
