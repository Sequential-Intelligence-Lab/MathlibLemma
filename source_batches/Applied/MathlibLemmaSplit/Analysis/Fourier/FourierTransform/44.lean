import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 45: VectorFourier Fourier transform as continuous linear map from L1 to C0
lemma VectorFourier.fourierIntegral_isContinuousLinearMap
  {𝕜 V W : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup V] [NormedSpace 𝕜 V] [MeasurableSpace V] [BorelSpace V]
  [NormedAddCommGroup W] [NormedSpace 𝕜 W] [TopologicalSpace W]
  (L : V →L[𝕜] W →L[𝕜] 𝕜)
  (e : AddChar 𝕜 Circle)
  (he : Continuous e) :
  ∃ (T : (V → 𝕜) →L[𝕜] (W → 𝕜)),
    ∀ f w, T f w = VectorFourier.fourierIntegral e volume L.toLinearMap₁₂ f w := by
  sorry
