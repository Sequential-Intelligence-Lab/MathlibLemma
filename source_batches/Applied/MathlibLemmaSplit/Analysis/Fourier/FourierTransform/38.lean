import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 39: Change of variables for fourierIntegral under linear equivalence in W
lemma VectorFourier.fourierIntegral_change_of_variables_frequency
  {𝕜 V W E : Type*} [CommRing 𝕜]
  [AddCommGroup V] [Module 𝕜 V] [TopologicalSpace V] [MeasurableSpace V] [BorelSpace V]
  [AddCommGroup W] [Module 𝕜 W] [TopologicalSpace W]
  [NormedAddCommGroup E] [NormedSpace ℂ E]
  (e : AddChar 𝕜 Circle)
  (μ : Measure V)
  (L : V →ₗ[𝕜] W →ₗ[𝕜] 𝕜)
  (A : W ≃ₗ[𝕜] W)
  (f : V → E) :
  VectorFourier.fourierIntegral e μ L f ∘ A =
    VectorFourier.fourierIntegral e μ (fun v => (L v).comp A.symm.toLinearMap) f := by
  sorry
