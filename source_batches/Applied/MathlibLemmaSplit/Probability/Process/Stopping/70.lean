import Mathlib

-- 71. Measurability of the event {τ < σ} for two stopping times.
lemma IsStoppingTime.measurableSet_lt
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
  (f : Filtration ι m) (τ σ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hσ : MeasureTheory.IsStoppingTime f σ) :
  MeasurableSet[hτ.measurableSpace ⊓ hσ.measurableSpace] {ω | τ ω < σ ω} := by
  sorry
