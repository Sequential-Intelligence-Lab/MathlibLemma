import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 65. Line derivative zero in all directions implies local constancy a.e.
lemma ae_lineDeriv_zero_imp_locallyConstant
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    {f : E → F}
    (hf : ∀ v, ∀ᵐ x ∂(Measure.addHaar E), lineDeriv ℝ f x v = 0) :
    ∀ᵐ x ∂(Measure.addHaar E),
      ∀ᵐ y ∂(Measure.addHaar E), f y = f x := by
  sorry
