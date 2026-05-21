import Mathlib

-- 58. Optional sampling for nonnegative supermartingales at bounded stopping times.
lemma supermartingale_stoppedValue_le
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedLinearOrderedGroup E] [NormedSpace ℝ E]
  (filt : Filtration ι m) (u : ι → Ω → E)
  (hu : MeasureTheory.Supermartingale u filt μ)
  (τ : Ω → WithTop ι) (hτ : MeasureTheory.IsStoppingTime filt τ)
  {N : ι} (hbd : ∀ ω, τ ω ≤ N) :
  ∫ ω, MeasureTheory.stoppedValue u τ ω ∂μ
  ≤ ∫ ω, u N ω ∂μ := by
  sorry
