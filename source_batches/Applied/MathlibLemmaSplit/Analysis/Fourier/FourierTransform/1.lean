import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 2: Fourier transform preserves support-invariance under scalar multiplication by unit circle
lemma VectorFourier.fourierIntegral_support_invariant_under_circle
  {𝕜 V W E : Type*} [CommRing 𝕜] [AddCommGroup V] [Module 𝕜 V] [MeasurableSpace V]
  [AddCommGroup W] [Module 𝕜 W]
  [NormedAddCommGroup E] [NormedSpace ℂ E]
  (e : AddChar 𝕜 Circle) (μ : Measure V) (L : V →ₗ[𝕜] W →ₗ[𝕜] 𝕜) (f : V → E) (c : Circle) :
  VectorFourier.fourierIntegral e μ L (fun v => (c : ℂ) • f v)
    = fun w => (c : ℂ) • VectorFourier.fourierIntegral e μ L f w := by
  sorry
