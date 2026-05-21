import Mathlib

-- 46. Conditional expectation of stopped value given stopped σ-algebra equals stopped value for martingale.
lemma condexp_stoppedValue_martingale
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι] [FirstCountableTopology ι]
  [Nonempty ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (filt : Filtration ι m)
  (u : ι → Ω → E) (hu : MeasureTheory.Martingale u filt μ)
  (τ : Ω → WithTop ι) (hτ : MeasureTheory.IsStoppingTime filt τ)
  [SigmaFinite (μ.trim hτ.measurableSpace_le)] :
  μ[MeasureTheory.stoppedValue u τ|hτ.measurableSpace]
    =ᵐ[μ]
  MeasureTheory.stoppedValue u τ := by
  sorry
