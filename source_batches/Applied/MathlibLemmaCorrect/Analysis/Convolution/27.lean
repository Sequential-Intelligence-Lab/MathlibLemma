import Mathlib

lemma convolution_L1_approx_identity_uniform_on_compact
  {𝕜 G E : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddLeftInvariant μ]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  (μ : MeasureTheory.Measure G)
  (φ : ℕ → G → 𝕜)
  (hφ_nonneg : ∀ n x, 0 ≤ φ n x)
  (hφ_int : ∀ n, ∫ x, φ n x ∂μ = 1)
  (hφ_tendsto : Tendsto (fun n => MeasureTheory.support (φ n)) atTop (𝓝 (0 : G)).smallSets)
  (f : G → E) (hf : Continuous f) (K : Set G) (hK : IsCompact K) :
  Tendsto (fun n x => (MeasureTheory.convolution (φ n) f (ContinuousLinearMap.lsmul 𝕜 E) μ x))
    atTop (𝓝[ K ] f) :=
by
  sorry
