import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 36. Lipschitz on convex set implies differentiability almost everywhere with respect to restriction
lemma LipschitzOnWith.ae_differentiableWithinAt_convex
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [MeasurableSpace E] [BorelSpace E]
    {μ : Measure E} [IsAddHaarMeasure μ]
    {C : ℝ≥0} {f : E → F} {s : Set E}
    (hs : Convex ℝ s) (hms : MeasurableSet s)
    (hf : LipschitzOnWith C f s) :
    ∀ᵐ x ∂(μ.restrict s), DifferentiableWithinAt ℝ f s x := by
  sorry
