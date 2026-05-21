import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 38. Differentiability of Lipschitz function at Lebesgue points of gradient
lemma differentiableAt_of_Lipschitz_and_approx_fderiv
    {E F : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [NormedAddCommGroup F] [NormedSpace ℝ F]
    [MeasurableSpace E] [BorelSpace E]
    [IsAddHaarMeasure (Measure.addHaar E)]
    {C : ℝ≥0} {f : E → F} (hf : LipschitzWith C f)
    (x : E)
    (happrox : ∀ᵐ y ∂(Measure.addHaar E),
        y ≠ x →
        ‖(f y - f x) - (fderiv ℝ f x (y - x))‖ ≤ dist y x^2) :
    DifferentiableAt ℝ f x := by
  sorry
