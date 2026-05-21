import Mathlib

-- 13. Stopped value of a progressively measurable process is measurable w.r.t. the stopping σ-alg.
lemma ProgMeasurable.measurable_stoppedValue'
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι] [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β) (τ : Ω → WithTop ι)
  (hu : MeasureTheory.ProgMeasurable filt u)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  Measurable[hτ.measurableSpace] (MeasureTheory.stoppedValue u τ) := by
  sorry
