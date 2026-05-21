import Mathlib

-- 55. Intersection of two stopping σ-algebras is still contained in the global measurable space.
lemma IsStoppingTime.measurableSpace_inf_le
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [Preorder ι]
  (f : Filtration ι m) (τ σ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hσ : MeasureTheory.IsStoppingTime f σ) :
  hτ.measurableSpace ⊓ hσ.measurableSpace ≤ m := by
  sorry
