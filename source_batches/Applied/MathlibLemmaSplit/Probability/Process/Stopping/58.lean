import Mathlib

-- 59. Stopped process at increasing sequence of times converges pointwise.
lemma stoppedProcess_tendsto_of_increasing
  {Ω ι β : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [Nonempty ι]
  (u : ι → Ω → β)
  (τ_n : ℕ → Ω → WithTop ι)
  (τ : Ω → WithTop ι)
  (hmono : ∀ n ω, τ_n n ω ≤ τ_n (n+1) ω)
  (hlim : ∀ ω, Filter.Tendsto (fun n => τ_n n ω) Filter.atTop (nhds (τ ω))) :
  ∀ i ω, Filter.Tendsto (fun n => MeasureTheory.stoppedProcess u (τ_n n) i ω)
    Filter.atTop (nhds (MeasureTheory.stoppedProcess u τ i ω)) := by
  sorry
