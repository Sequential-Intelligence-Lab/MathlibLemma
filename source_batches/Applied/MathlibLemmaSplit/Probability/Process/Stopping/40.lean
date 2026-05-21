import Mathlib

-- 41. Monotone convergence for stopped processes (pointwise).
lemma stoppedProcess_tendsto_id
  {Ω ι β : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι]
  (u : ι → Ω → β) (τ_n : ℕ → Ω → WithTop ι)
  (hmono : ∀ n ω, τ_n n ω ≤ τ_n (n+1) ω)
  (hlim : ∀ ω, (⨆ n, τ_n n ω) = ⊤) :
  ∀ i ω, Filter.Tendsto (fun n => MeasureTheory.stoppedProcess u (τ_n n) i ω)
    Filter.atTop (nhds (u i ω)) := by
  sorry
