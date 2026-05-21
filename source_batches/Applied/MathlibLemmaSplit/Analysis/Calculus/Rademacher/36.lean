import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 37. Line derivative exists and equals zero a.e. for constant Lipschitz function
lemma LipschitzWith.ae_lineDeriv_const
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    (c : ℝ) :
    ∀ᵐ x ∂(Measure.addHaar E), lineDeriv ℝ (fun _ : E => c) x = fun _ => 0 := by
  sorry
