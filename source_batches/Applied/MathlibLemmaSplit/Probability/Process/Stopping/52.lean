import Mathlib

-- 53. Characterization of IsStoppingTime by preimages of singleton sets.
lemma IsStoppingTime_iff_measurable_eq_singleton
  {Ω ι : Type*} {m : MeasurableSpace Ω} [Preorder ι] [Countable ι]
  (f : Filtration ι m) (τ : Ω → WithTop ι) :
  MeasureTheory.IsStoppingTime f τ
  ↔ ∀ i : ι, MeasurableSet[f i] {ω | τ ω = i} := by
  sorry
