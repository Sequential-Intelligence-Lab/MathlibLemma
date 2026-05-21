import Mathlib

-- 31. Independence of stopped values under independent stopping times.
lemma stoppedValue_indep
  {Ω ι β γ : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [Nonempty ι]
  (u : ι → Ω → β) (v : ι → Ω → γ)
  (τ σ : Ω → WithTop ι)
  (hindep : MeasureTheory.IndepFun τ σ μ)
  (hfin : ∀ᵐ ω ∂μ, τ ω ≠ ⊤ ∧ σ ω ≠ ⊤) :
  MeasureTheory.IndepFun
    (MeasureTheory.stoppedValue u τ)
    (MeasureTheory.stoppedValue v σ) μ := by
  sorry
