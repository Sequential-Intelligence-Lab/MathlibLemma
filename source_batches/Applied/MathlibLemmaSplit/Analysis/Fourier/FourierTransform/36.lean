import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 37: Fourier integral over product of functions in product space
lemma VectorFourier.fourierIntegral_prod_space_factorization
  {𝕜 V1 V2 W1 W2 E1 E2 : Type*} [CommRing 𝕜]
  [AddCommGroup V1] [Module 𝕜 V1] [TopologicalSpace V1] [MeasurableSpace V1] [BorelSpace V1]
  [AddCommGroup V2] [Module 𝕜 V2] [TopologicalSpace V2] [MeasurableSpace V2] [BorelSpace V2]
  [AddCommGroup W1] [Module 𝕜 W1] [TopologicalSpace W1]
  [AddCommGroup W2] [Module 𝕜 W2] [TopologicalSpace W2]
  [NormedAddCommGroup E1] [NormedSpace ℂ E1]
  [NormedAddCommGroup E2] [NormedSpace ℂ E2]
  (e : AddChar 𝕜 Circle)
  (μ1 : Measure V1) (μ2 : Measure V2)
  (L1 : V1 →ₗ[𝕜] W1 →ₗ[𝕜] 𝕜) (L2 : V2 →ₗ[𝕜] W2 →ₗ[𝕜] 𝕜)
  (f1 : V1 → E1) (f2 : V2 → E2) :
  VectorFourier.fourierIntegral e (μ1.prod μ2)
    (L1.prod_map L2)
    (fun p : V1 × V2 => (f1 p.1, f2 p.2)) =
  fun (w : W1 × W2) =>
    (VectorFourier.fourierIntegral e μ1 L1 f1 w.1,
     VectorFourier.fourierIntegral e μ2 L2 f2 w.2) := by
  sorry
