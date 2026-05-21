import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 26. Differentiability a.e. for Lipschitz function along a fixed subspace
lemma LipschitzWith.ae_differentiableAt_subspace
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    {C : ℝ≥0} {f : E → F} (hf : LipschitzWith C f)
    (P : Submodule ℝ E) :
    ∀ᵐ x ∂(Measure.addHaar E), ∀ v ∈ P, LineDifferentiableAt ℝ f x v := by
  sorry
