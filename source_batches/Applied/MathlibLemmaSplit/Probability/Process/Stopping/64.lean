import Mathlib

-- 65. Stopped process is uniformly bounded in Lp if process is.
lemma memLp_stoppedProcess_uniform
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  (u : ι → Ω → E) (p : ℝ≥0∞)
  (τ : Ω → WithTop ι)
  (hu : ∀ i, MemLp (u i) p μ) :
  ∀ i, MemLp (MeasureTheory.stoppedProcess u τ i) p μ := by
  sorry
