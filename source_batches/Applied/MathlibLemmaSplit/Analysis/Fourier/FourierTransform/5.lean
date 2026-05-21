import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 6: Lipschitz bound for fourierIntegral as function of w with explicit constant using L1 norm
lemma VectorFourier.lipschitz_fourierIntegral_in_frequency
  {𝕜 V W E : Type*} [CommRing 𝕜] [TopologicalSpace 𝕜] [IsTopologicalRing 𝕜]
  [AddCommGroup V] [Module 𝕜 V] [TopologicalSpace V] [MeasurableSpace V] [BorelSpace V]
  [AddCommGroup W] [Module 𝕜 W] [TopologicalSpace W] [PseudoMetricSpace W]
  [NormedAddCommGroup E] [NormedSpace ℂ E]
  (e : AddChar 𝕜 Circle) (μ : Measure V)
  (L : V →ₗ[𝕜] W →ₗ[𝕜] 𝕜)
  (he : Continuous e) (hL : LipschitzWith 1 fun p : V × W => L p.1 p.2)
  (f : V → E) (hf : Integrable f μ) :
  ∃ K, 0 ≤ K ∧
    LipschitzWith K (VectorFourier.fourierIntegral e μ L f) := by
  sorry
