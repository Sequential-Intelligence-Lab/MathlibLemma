import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 11: Fourier integral of a compactly supported continuous function is uniformly continuous
lemma VectorFourier.uniformContinuous_fourierIntegral_of_compact_support
  {𝕜 V W E : Type*} [CommRing 𝕜] [TopologicalSpace 𝕜] [IsTopologicalRing 𝕜]
  [AddCommGroup V] [Module 𝕜 V] [NormedSpace ℝ V]
  [TopologicalSpace V] [MeasurableSpace V] [BorelSpace V] [LocallyCompactSpace V]
  [AddCommGroup W] [Module 𝕜 W] [NormedSpace ℝ W]
  [TopologicalSpace W] [PseudoMetricSpace W]
  [NormedAddCommGroup E] [NormedSpace ℂ E]
  (e : AddChar 𝕜 Circle)
  (μ : Measure V)
  (L : V →ₗ[𝕜] W →ₗ[𝕜] 𝕜)
  (he : Continuous e) (hL : Continuous fun p : V × W => L p.1 p.2)
  (f : V → E)
  (hf : Continuous f) (hcomp : IsCompact (Function.support f)) :
  UniformContinuous (VectorFourier.fourierIntegral e μ L f) := by
  sorry
