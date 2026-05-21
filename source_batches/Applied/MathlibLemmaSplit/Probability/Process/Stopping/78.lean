import Mathlib

-- 79. Stopped process preserves measurability in ω if u is measurable in both variables.
lemma stoppedProcess_measurable_in_ω
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [MeasurableSpace ι] [BorelSpace ι] [TopologicalSpace β]
  (u : ι → Ω → β)
  (hu : Measurable fun p : ι × Ω => u p.1 p.2)
  (τ : Ω → WithTop ι) (t : ι) :
  Measurable fun ω => MeasureTheory.stoppedProcess u τ t ω := by
  sorry
