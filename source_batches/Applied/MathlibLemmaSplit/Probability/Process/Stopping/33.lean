import Mathlib

-- 34. Stopped value of a predictable process is measurable w.r.t. the predictable σ-algebra.
lemma stoppedValue_predictable_measurable
  {Ω ι β : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  [SecondCountableTopology ι] [MeasurableSpace ι] [BorelSpace ι]
  [TopologicalSpace β]
  (filt : Filtration ι m) (u : ι → Ω → β)
  (hu : MeasureTheory.PredictableProcess filt u)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ) :
  Measurable[hτ.measurableSpace] (MeasureTheory.stoppedValue u τ) := by
  sorry
