import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 50. Differentiability of Lipschitz maps between finite-dimensional norms along a basis a.e.
lemma LipschitzWith.ae_hasFDerivAt_basis
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [MeasurableSpace E] [BorelSpace E] [IsAddHaarMeasure (Measure.addHaar E)]
    {f : E → F} {C : ℝ≥0} (hf : LipschitzWith C f) :
    ∀ᵐ x ∂(Measure.addHaar E),
      ∀ v : Basis (Fin (finrank ℝ E)) ℝ E, HasFDerivAt f (fderiv ℝ f x) x := by
  sorry
