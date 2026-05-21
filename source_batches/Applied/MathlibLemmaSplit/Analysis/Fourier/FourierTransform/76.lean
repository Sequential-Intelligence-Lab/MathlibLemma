import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 77: VectorFourier integral equals Bochner integral over kernel times f
lemma VectorFourier.fourierIntegral_as_bochner_integral
  {𝕜 V W E : Type*} [CommRing 𝕜] [TopologicalSpace 𝕜] [IsTopologicalRing 𝕜]
  [AddCommGroup V] [Module 𝕜 V] [TopologicalSpace V] [MeasurableSpace V] [BorelSpace V]
  [AddCommGroup W] [Module 𝕜 W] [TopologicalSpace W]
  [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
  (e : AddChar 𝕜 Circle) (μ : Measure V)
  (L : V →ₗ[𝕜] W →ₗ[𝕜] 𝕜)
  (f : V → E) (w : W) :
  VectorFourier.fourierIntegral e μ L f w =
    ∫ v, (e (-L v w) : ℂ) • f v ∂μ := by
  sorry
