import Mathlib

-- 94. Stopped process is almost surely equal when τ and σ agree a.e.
lemma stoppedProcess_ae_eq_of_ae_eq
  {Ω ι β : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [Nonempty ι]
  (u : ι → Ω → β)
  (τ σ : Ω → WithTop ι)
  (h : τ =ᵐ[μ] σ) :
  MeasureTheory.stoppedProcess u τ =ᵐ[μ] MeasureTheory.stoppedProcess u σ := by
  sorry
