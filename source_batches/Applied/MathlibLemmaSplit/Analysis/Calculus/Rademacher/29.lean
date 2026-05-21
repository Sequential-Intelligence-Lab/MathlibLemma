import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 30. Convergence of difference quotients in measure to line derivative for Lipschitz functions
lemma tendsto_inv_smul_sub_in_measure_of_Lipschitz
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    {f : E → ℝ} {C : ℝ≥0} (hf : LipschitzWith C f)
    (v : E) :
    Filter.Tendsto
      (fun t : ℝ => (fun x => t⁻¹ * (f (x + t • v) - f x)))
      (𝓝[>] 0)
      (Filter.inMeasure (Measure.addHaar E)
        (fun x => lineDeriv ℝ f x v)) := by
  sorry
