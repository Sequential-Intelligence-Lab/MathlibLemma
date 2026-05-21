import Mathlib


/-
Below are many conjectural or missing-style lemmas inspired by the Rademacher file,
Lipschitz theory, line derivatives, measure theory, functional analysis, and their
interaction. All proofs are left as `sorry`.
-/
-- 51. Lipschitz regularity of convolution of L¹ function with compactly supported kernel
lemma lipschitz_convolution_L1
    {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [MeasurableSpace E] [BorelSpace E] [IsAddHaarMeasure (Measure.addHaar E)]
    (K : E → ℝ) (f : E → ℝ)
    (hK : HasCompactSupport K)
    (hK_lip : ∃ C : ℝ≥0, LipschitzWith C K)
    (hf : Integrable f (Measure.addHaar E)) :
    ∃ C' : ℝ≥0, LipschitzWith C' (fun x => ∫ y, K (x - y) * f y ∂(Measure.addHaar E)) := by
  sorry
