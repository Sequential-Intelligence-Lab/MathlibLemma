import Mathlib

-- 64. Stopped value is bounded by supremum of process if paths are bounded.
lemma norm_stoppedValue_le_sup
  {Ω ι : Type*} {m : MeasurableSpace Ω}
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E]
  (u : ι → Ω → E) (τ : Ω → WithTop ι)
  (C : ℝ)
  (hbd : ∀ i ω, ‖u i ω‖ ≤ C) :
  ∀ ω, ‖MeasureTheory.stoppedValue u τ ω‖ ≤ C := by
  sorry
