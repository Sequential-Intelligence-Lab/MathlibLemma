import Mathlib

-- 4. Maximum of a family of stopping times indexed by a finite type is a stopping time.
lemma IsStoppingTime.iSup_finite
  {Ω ι ι' : Type*} {m : MeasurableSpace Ω} [Preorder ι] [Fintype ι']
  (f : Filtration ι m) (τ : ι' → Ω → WithTop ι)
  (hτ : ∀ j, MeasureTheory.IsStoppingTime f (τ j)) :
  MeasureTheory.IsStoppingTime f (fun ω => ⨆ j, τ j ω) := by
  sorry
