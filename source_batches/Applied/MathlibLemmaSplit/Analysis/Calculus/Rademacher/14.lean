import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 15. Line derivative measurability in both variables (x and v)
lemma measurable_lineDeriv_prod
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    {C : ℝ≥0} {f : E → F} (hf : LipschitzWith C f) :
    Measurable (fun p : E × E => lineDeriv ℝ f p.1 p.2) := by
  sorry
