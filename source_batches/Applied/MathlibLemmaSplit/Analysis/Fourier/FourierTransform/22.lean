import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 23: VectorFourier version: convolution theorem
lemma VectorFourier.fourierIntegral_convolution
  {𝕜 V W : Type*} [CommRing 𝕜]
  [AddCommGroup V] [Module 𝕜 V] [TopologicalSpace V] [MeasurableSpace V] [BorelSpace V]
  [AddCommGroup W] [Module 𝕜 W] [TopologicalSpace W]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]
  (e : AddChar 𝕜 Circle)
  (μ : Measure V) [μ.IsAddLeftInvariant]
  (L : V →ₗ[𝕜] W →ₗ[𝕜] 𝕜)
  (f g : V → ℂ)
  (hf : Integrable f μ) (hg : Integrable g μ) :
  VectorFourier.fourierIntegral e μ L
    (fun x => ∫ v, f v * g (x - v) ∂μ) =
  fun w =>
    VectorFourier.fourierIntegral e μ L f w *
      VectorFourier.fourierIntegral e μ L g w := by
  sorry
