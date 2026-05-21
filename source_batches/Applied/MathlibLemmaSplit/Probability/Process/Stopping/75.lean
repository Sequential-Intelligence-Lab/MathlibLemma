import Mathlib

-- 76. StoppedProcess is right-continuous in time if u is.
lemma stoppedProcess_rightContinuous
  {Ω ι β : Type*} [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [Nonempty ι] [MetricSpace β]
  (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hRC : ∀ ω, ContinuousAt (fun t => u t ω) (Filter.principal {t | True})) :
  ∀ ω, ContinuousAt (fun t => MeasureTheory.stoppedProcess u τ t ω)
    (Filter.principal {t | True}) := by
  sorry
