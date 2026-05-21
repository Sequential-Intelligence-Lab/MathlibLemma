import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 81: VectorFourier transform respects direct sums
lemma VectorFourier.fourierIntegral_direct_sum
  {𝕜 : Type*} [IsROrC 𝕜]
  {V₁ V₂ W₁ W₂ : Type*}
  [NormedAddCommGroup V₁] [NormedSpace 𝕜 V₁] [MeasurableSpace V₁] [BorelSpace V₁]
  [NormedAddCommGroup V₂] [NormedSpace 𝕜 V₂] [MeasurableSpace V₂] [BorelSpace V₂]
  [NormedAddCommGroup W₁] [NormedSpace 𝕜 W₁] [TopologicalSpace W₁]
  [NormedAddCommGroup W₂] [NormedSpace 𝕜 W₂] [TopologicalSpace W₂]
  (e : AddChar 𝕜 Circle)
  (μ₁ : Measure V₁) (μ₂ : Measure V₂)
  (L₁ : V₁ →L[𝕜] W₁ →L[𝕜] 𝕜)
  (L₂ : V₂ →L[𝕜] W₂ →L[𝕜] 𝕜)
  (f₁ : V₁ → 𝕜) (f₂ : V₂ → 𝕜) :
  VectorFourier.fourierIntegral e (μ₁.prod μ₂)
    (L₁.prod_map L₂).toLinearMap₁₂
    (fun p => (f₁ p.1, f₂ p.2)) =
  fun w => (VectorFourier.fourierIntegral e μ₁ L₁.toLinearMap₁₂ f₁ w.1,
            VectorFourier.fourierIntegral e μ₂ L₂.toLinearMap₁₂ f₂ w.2) := by
  sorry
