import Mathlib

-- 93. Stopped value is almost surely equal when τ and σ agree a.e.
lemma stoppedValue_ae_eq_of_ae_eq
  {Ω ι β : Type*} {m : MeasurableSpace Ω} {μ : MeasureTheory.Measure Ω}
  [Nonempty ι]
  (u : ι → Ω → β)
  (τ σ : Ω → WithTop ι)
  (h : τ =ᵐ[μ] σ) :
  MeasureTheory.stoppedValue u τ =ᵐ[μ] MeasureTheory.stoppedValue u σ := by
  classical
  refine h.mono ?_
  intro ω hω
  -- Use the pointwise equality τ ω = σ ω to rewrite inside stoppedValue
  simpa [MeasureTheory.stoppedValue, hω]
