import Mathlib

-- 56. For τ ≤ σ, σ-algebra of τ is contained in σ-algebra of σ.
lemma IsStoppingTime.measurableSpace_mono_le
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [Preorder ι]
  (f : Filtration ι m)
  (τ σ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime f τ)
  (hσ : MeasureTheory.IsStoppingTime f σ)
  (hle : ∀ ω, τ ω ≤ σ ω) :
  hτ.measurableSpace ≤ hσ.measurableSpace := by
  sorry
