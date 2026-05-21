import Mathlib

/-- The convergence of finite measures in total variation and of their total mass implies the
weak convergence of their normalizations. -/
lemma FiniteMeasure.tendsto_normalize_of_tendsto_tv
    {Ω : Type*} [Nonempty Ω] [MeasurableSpace Ω]
    {ι : Type*} {F : Filter ι}
    {μs : ι → MeasureTheory.FiniteMeasure Ω}
    {μ : MeasureTheory.FiniteMeasure Ω}
    (hμ : μ ≠ 0)
    (hTV : Tendsto (fun i => ((μs i : Measure Ω) - (μ : Measure Ω)).real.univ) F (𝓝 0))
    (hmass : Tendsto (fun i => (μs i).mass) F (𝓝 μ.mass)) :
    Tendsto (fun i => (μs i).normalize) F (𝓝 μ.normalize) := by
  sorry
