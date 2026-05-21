import Mathlib

lemma convolution_tendsto_ae_of_L1_approx
  {𝕜 G E : Type*} [IsROrC 𝕜]
  [NormedAddCommGroup G] [NormedSpace 𝕜 G] [TopologicalSpace G]
  [MeasurableSpace G] [BorelSpace G]
  [MeasureTheory.SFinite μ] [MeasureTheory.IsAddLeftInvariant μ]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  (μ : MeasureTheory.Measure G)
  (φ : ℕ → G → 𝕜)
  (f : G → E)
  (hφ_nonneg : ∀ n x, 0 ≤ φ n x)
  (hφ_int : ∀ n, ∫ x, φ n x ∂μ = 1)
  (hφ_L1 : ∀ n, Integrable (φ n) μ)
  (hφ_tendsto0 : Tendsto (fun n => MeasureTheory.support (φ n)) atTop (𝓝 (0 : G)).smallSets)
  (hf : Integrable f μ) :
  (MeasureTheory.convolution (φ ·) f (ContinuousLinearMap.lsmul 𝕜 E) μ)
    ⟶ᵐ[μ] f :=
by
  sorry
