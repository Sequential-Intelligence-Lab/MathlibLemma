import Mathlib

-- 66. Measurability of map (ω, t) ↦ stoppedProcess u τ t ω.
lemma measurable_stoppedProcess_in_prod
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [MeasurableSpace ι] [BorelSpace ι] [TopologicalSpace β]
  (u : ι → Ω → β)
  (hu : Measurable (fun p : ι × Ω => u p.1 p.2))
  (τ : Ω → WithTop ι) :
  Measurable fun p : ι × Ω => MeasureTheory.stoppedProcess u τ p.1 p.2 := by
  sorry
