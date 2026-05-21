import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 83. Lp-boundedness of gradient of Lipschitz scalar function for any p ∈ [1, ∞]
lemma LipschitzWith.memLp_fderiv_p
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] [IsAddHaarMeasure (Measure.addHaar E)]
    (f : E → ℝ) {C : ℝ≥0} (hf : LipschitzWith C f) {p : ℝ} (hp : 1 ≤ p) :
    MemLp (fun x => fderiv ℝ f x) p (Measure.addHaar E) := by
  sorry
