import Mathlib

lemma convolution_limit_of_approx_identity_uniform_on_compact
  {𝕜 G E : Type*} [RCLike 𝕜]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G] [MeasureTheory.IsAddLeftInvariant μ] [MeasureTheory.SFinite μ]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  (μ : MeasureTheory.Measure G) (L : 𝕜 →L[𝕜] E →L[𝕜] E)
  (K : Set G) (hK : IsCompact K)
  (φ : ℕ → G → 𝕜) (f : G → E)
  (hφ_nonneg : ∀ n x, 0 ≤ φ n x)
  (hφ_int : ∀ n, ∫ x, φ n x ∂μ = 1)
  (hφ_support : ∀ n, (MeasureTheory.support (φ n)) ⊆ Metric.ball 0 (1 / (n+1)))
  (hf : Continuous f) :
  Tendsto (fun n => MeasureTheory.convolution (φ n) f (ContinuousLinearMap.lsmul 𝕜 E) μ)
    atTop (𝓝[ K ] f) :=
by
  sorry
