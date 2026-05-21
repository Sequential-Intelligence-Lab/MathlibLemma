import Mathlib

-- 16. Stopped process preserves optional measurability.
lemma Optional.measurable_stoppedProcess
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι] [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β] [MetrizableSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (hcadlag : ∀ ω, Continuous fun t => u t ω)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  MeasureTheory.ProgMeasurable filt (MeasureTheory.stoppedProcess u τ) := by
  sorry
