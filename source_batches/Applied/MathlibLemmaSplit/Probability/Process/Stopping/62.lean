import Mathlib

-- 63. Dominated convergence for stopped processes in L¹.
lemma stoppedProcess_L1_tendsto
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (u_n : ℕ → ι → Ω → E)
  (u : ι → Ω → E)
  (τ : Ω → WithTop ι)
  (hconv : ∀ i, (fun ω => u_n · i ω) →ᵐ[μ] (fun ω => u i ω))
  (hbd : ∃ C, ∀ n i, ∀ᵐ ω ∂μ, ‖u_n n i ω‖ ≤ C)
  (hint : ∀ n i, Integrable (u_n n i) μ)
  (hintu : ∀ i, Integrable (u i) μ) :
  ∀ i, Filter.Tendsto (fun n =>
    ∫ ω, MeasureTheory.stoppedProcess (u_n n) τ i ω ∂μ)
    Filter.atTop
    (nhds (∫ ω, MeasureTheory.stoppedProcess u τ i ω ∂μ)) := by
  sorry
