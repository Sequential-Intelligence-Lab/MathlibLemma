import Mathlib

-- 1. A stopping time taking values in a lower set is bounded above.
lemma IsStoppingTime.exists_upper_bound_range_withTop
  {Ω ι : Type*} {m : MeasurableSpace Ω} [Preorder ι]
  (f : Filtration ι m) (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (h : ∃ i : ι, {ω | τ ω ≤ i}.Univ) :
  ∃ i : ι, Set.range τ ⊆ Set.Iic (i : WithTop ι) := by
  sorry
