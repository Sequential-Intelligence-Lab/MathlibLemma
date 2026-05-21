import Mathlib

-- 54. If τ is measurable w.r.t. f i, then it is a stopping time bounded by i.
lemma IsStoppingTime_of_measurable_le
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [Preorder ι] [TopologicalSpace ι] [OrderTopology ι] [SecondCountableTopology ι]
  (f : Filtration ι m) (τ : Ω → WithTop ι) (i : ι)
  (hτ : Measurable[f i] τ) :
  MeasureTheory.IsStoppingTime f τ := by
  sorry
