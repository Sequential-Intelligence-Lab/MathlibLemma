import Mathlib


/-
The lemmas below are intentionally left with `sorry` proofs.
They are meant as potential additions to mathlib, suggested from
the perspective of how the Fourier-analytic API in the user's
file might naturally interact with other parts of the library.
-/
-- 25: Two-parameter continuity of fourierIntegral in both function and frequency
lemma VectorFourier.continuous_in_both_arguments
  {𝕜 V W E : Type*} [CommRing 𝕜] [TopologicalSpace 𝕜] [IsTopologicalRing 𝕜]
  [AddCommGroup V] [Module 𝕜 V] [TopologicalSpace V] [MeasurableSpace V] [BorelSpace V]
  [AddCommGroup W] [Module 𝕜 W] [TopologicalSpace W]
  [NormedAddCommGroup E] [NormedSpace ℂ E] [CompleteSpace E]
  (e : AddChar 𝕜 Circle) (he : Continuous e)
  (μ : Measure V)
  (L : V →ₗ[𝕜] W →ₗ[𝕜] 𝕜) (hL : Continuous fun p : V × W => L p.1 p.2)
  (f : ℝ → V → E)
  (hf : ∀ t, Integrable (f t) μ)
  (hcont : Continuous (fun (p : ℝ × V) => f p.1 p.2)) :
  Continuous (fun p : ℝ × W =>
    VectorFourier.fourierIntegral e μ L (f p.1) p.2) := by
  sorry
