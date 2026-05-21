import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 8: Fubini-style lemma for parameterized fourierIntegral with product measure
lemma VectorFourier.integral_param_fourierIntegral_swap
  {𝕜 : Type*} [CommRing 𝕜] [TopologicalSpace 𝕜] [IsTopologicalRing 𝕜]
  {V W P E : Type*}
  [AddCommGroup V] [Module 𝕜 V] [TopologicalSpace V] [MeasurableSpace V] [BorelSpace V]
  [AddCommGroup W] [Module 𝕜 W] [TopologicalSpace W] [MeasurableSpace W] [BorelSpace W]
  [TopologicalSpace P] [MeasurableSpace P]
  [NormedAddCommGroup E] [NormedSpace ℂ E]
  {μ : Measure V} {ν : Measure W} {ρ : Measure P}
  [SigmaFinite μ] [SigmaFinite ν]
  (e : AddChar 𝕜 Circle)
  (L : V →ₗ[𝕜] W →ₗ[𝕜] 𝕜)
  (he : Continuous e) (hL : Continuous fun p : V × W => L p.1 p.2)
  (f : P → V → E)
  (hf : Integrable (fun p : P × V => f p.1 p.2) (ρ.prod μ)) :
  ∫ p, VectorFourier.fourierIntegral e μ L (f p) = 
      fun w => ∫ p, VectorFourier.fourierIntegral e μ L (f p) w ∂ρ := by
  sorry
