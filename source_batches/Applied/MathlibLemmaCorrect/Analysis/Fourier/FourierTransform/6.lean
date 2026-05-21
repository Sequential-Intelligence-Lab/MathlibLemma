import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 7: Measurability of fourierIntegral in the (w, parameter)-pair when f depends on parameter
lemma VectorFourier.aestronglyMeasurable_fourierIntegral_param
  {𝕜 : Type*} [CommRing 𝕜] [TopologicalSpace 𝕜] [IsTopologicalRing 𝕜]
  {V W P E : Type*}
  [AddCommGroup V] [Module 𝕜 V] [TopologicalSpace V] [MeasurableSpace V] [BorelSpace V]
  [AddCommGroup W] [Module 𝕜 W] [TopologicalSpace W] [MeasurableSpace W] [BorelSpace W]
  [TopologicalSpace P] [MeasurableSpace P]
  [NormedAddCommGroup E] [NormedSpace ℂ E]
  (e : AddChar 𝕜 Circle)
  (μ : Measure V) (ν : Measure P)
  (L : V →ₗ[𝕜] W →ₗ[𝕜] 𝕜)
  (he : Continuous e) (hL : Continuous fun p : V × W => L p.1 p.2)
  (f : P → V → E)
  (hf : AEStronglyMeasurable (fun p : P × V => f p.1 p.2) (ν.prod μ)) :
  AEStronglyMeasurable
    (fun q : P × W =>
      VectorFourier.fourierIntegral e μ L (f q.1) q.2)
    (ν.prod (volume : Measure W)) := by
  sorry
