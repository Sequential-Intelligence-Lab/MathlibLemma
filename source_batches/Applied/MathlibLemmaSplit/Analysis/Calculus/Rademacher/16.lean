import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 17. Lp membership of fderiv for Lipschitz scalar function
lemma LipschitzWith.memLp_fderiv
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [FiniteDimensional ℝ E] [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    {f : E → ℝ} {C : ℝ≥0} (hf : LipschitzWith C f) :
    MemLp (fun x => fderiv ℝ f x) ∞ (Measure.addHaar E) := by
  sorry
