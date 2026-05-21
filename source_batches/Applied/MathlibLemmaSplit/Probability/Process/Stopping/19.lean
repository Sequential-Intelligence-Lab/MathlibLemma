import Mathlib

-- 20. Optional sampling inequality for submartingales at bounded times.
lemma submartingale_stoppedValue_le
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (filt : Filtration ι m) (u : ι → Ω → E)
  (hu : MeasureTheory.Submartingale u filt μ)
  (τ : Ω → WithTop ι) (hτ : MeasureTheory.IsStoppingTime filt τ)
  {i : ι} (hbd : ∀ ω, τ ω ≤ i) :
  ∫ ω, ‖MeasureTheory.stoppedValue u τ ω‖ ∂μ
  ≤ ∫ ω, ‖u i ω‖ ∂μ := by
  sorry
