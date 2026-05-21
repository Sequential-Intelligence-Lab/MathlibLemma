import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 25. Finiteness of Hausdorff measure of image of Lipschitz map on compact set
lemma lipschitz_image_compact_hausdorffMeasure_lt_top
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MetricSpace F]
    (s : Set E) (hs : IsCompact s)
    {C : ℝ≥0} {f : E → F} (hf : LipschitzWith C f) :
    (Measure.hausdorff (finrank ℝ E)) (f '' s) < ∞ := by
  sorry
