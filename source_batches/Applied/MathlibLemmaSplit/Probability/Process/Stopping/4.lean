import Mathlib

-- 5. Composition of a stopping time with a monotone map on the index.
lemma IsStoppingTime.comp_mono
  {Ω ι κ : Type*} {m : MeasurableSpace Ω}
  [Preorder ι] [Preorder κ]
  (f : Filtration κ m) (g : κ → ι)
  (hg : Monotone g)
  (τ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime (f.comap g) τ) :
  MeasureTheory.IsStoppingTime f (fun ω => (WithTop.map g (τ ω))) := by
  sorry
