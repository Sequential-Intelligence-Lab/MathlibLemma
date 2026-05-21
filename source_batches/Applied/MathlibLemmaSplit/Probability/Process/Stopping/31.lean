import Mathlib

-- 32. Stopped value preserves symmetry of a process.
lemma stoppedValue_symm
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E]
  (u : ι → Ω → E)
  (τ : Ω → WithTop ι)
  (hsymm : ∀ i, MeasureTheory.Symmetric (u i) μ) :
  MeasureTheory.Symmetric (MeasureTheory.stoppedValue u τ) μ := by
  sorry
