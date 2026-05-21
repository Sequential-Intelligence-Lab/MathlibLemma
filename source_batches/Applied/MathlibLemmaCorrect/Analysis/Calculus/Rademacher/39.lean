import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 40. Equality of fderiv almost everywhere for Lipschitz functions agreeing a.e.
lemma fderiv_ae_eq_of_ae_eq_Lipschitz
    {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    {f g : E → ℝ} {C : ℝ≥0}
    (hf : LipschitzWith C f) (hg : LipschitzWith C g)
    (hfg : f =ᵐ[Measure.addHaar E] g) :
    (fun x => fderiv ℝ f x) =ᵐ[Measure.addHaar E] fun x => fderiv ℝ g x := by
  sorry
