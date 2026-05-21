import Mathlib

/-- A sequence of probability measures with uniformly integrable densities and convergent
integrals converges weakly. -/
lemma ProbabilityMeasure.tendsto_of_uniformIntegrable
    {Ω : Type*} [MeasurableSpace Ω]
    {ι : Type*} {F : Filter ι}
    {μs : ι → MeasureTheory.ProbabilityMeasure Ω}
    {μ : MeasureTheory.ProbabilityMeasure Ω}
    (ρ : Measure Ω) [SigmaFinite ρ]
    (hs : ∀ i, (μs i : Measure Ω) ≪ ρ)
    (hμ : (μ : Measure Ω) ≪ ρ)
    (f : Ω → ℝ)
    (hint : ∀ i, Integrable f (μs i : Measure Ω))
    (hunif : MeasureTheory.UniformIntegrable (fun i x => f x) (fun i => (μs i : Measure Ω)))
    (hconv : Tendsto (fun i => ∫ x, f x ∂(μs i : Measure Ω)) F
      (𝓝 (∫ x, f x ∂(μ : Measure Ω)))) :
    Tendsto μs F (𝓝 μ) := by
  sorry
