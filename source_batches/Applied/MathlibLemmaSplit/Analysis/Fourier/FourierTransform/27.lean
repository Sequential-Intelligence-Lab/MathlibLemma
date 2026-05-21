import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 28: VectorFourier: norm preservation for L2 inner product spaces
lemma VectorFourier.fourierIntegral_preserves_L2_norm
  {𝕜 V W : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup V] [InnerProductSpace 𝕜 V]
  [MeasurableSpace V] [BorelSpace V] [FiniteDimensional 𝕜 V]
  [NormedAddCommGroup W] [InnerProductSpace 𝕜 W]
  [MeasurableSpace W] [BorelSpace W] [FiniteDimensional 𝕜 W]
  (L : V →L[𝕜] W →L[𝕜] 𝕜)
  (f : V → 𝕜) (hf : Integrable f) :
  ∫ v, ‖VectorFourier.fourierIntegral (Real.fourierChar) volume L.toLinearMap₁₂ f v‖^2
    =
  ∫ v, ‖f v‖^2 := by
  sorry
