import Mathlib

-- 51. Lp-boundedness of stopped values under uniform Lp bounds of the process.
lemma memLp_stoppedValue_uniform
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (u : ι → Ω → E) (p : ℝ≥0∞)
  (τ : Ω → WithTop ι)
  (hu : ∀ i, MemLp (u i) p μ)
  (hbd : ∀ i j, MemLp (u i - u j) p μ) :
  MemLp (MeasureTheory.stoppedValue u τ) p μ := by
  sorry
