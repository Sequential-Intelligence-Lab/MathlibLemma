import Mathlib

-- 67. StoppedProcess preserves cadlag property in both time and ω under strong assumptions.
lemma stoppedProcess_cadlag_in_both
  {Ω ι β : Type*} [TopologicalSpace Ω] [LinearOrder ι]
  [TopologicalSpace ι] [OrderTopology ι] [Nonempty ι]
  [MetricSpace β]
  (u : ι → Ω → β)
  (hcad : ∀ ω, Continuous fun t => u t ω)
  (τ : Ω → WithTop ι)
  (hτ : Continuous τ) :
  Continuous fun p : ι × Ω => MeasureTheory.stoppedProcess u τ p.1 p.2 := by
  sorry
