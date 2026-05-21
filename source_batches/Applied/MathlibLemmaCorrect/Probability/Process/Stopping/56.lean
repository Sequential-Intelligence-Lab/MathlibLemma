import Mathlib

-- 57. Conditional expectation with respect to min of two stopping times is equal on {τ ≤ σ}.
lemma condexp_min_stopping_eq_on_le
  {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
  [LinearOrder ι] [TopologicalSpace ι] [OrderTopology ι]
  {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  (filt : Filtration ι m) (f : Ω → E)
  (τ σ : Ω → WithTop ι)
  (hτ : MeasureTheory.IsStoppingTime filt τ)
  (hσ : MeasureTheory.IsStoppingTime filt σ)
  [SigmaFinite (μ.trim (hτ.min hσ).measurableSpace_le)] :
  μ[f|(hτ.min hσ).measurableSpace]
    =ᵐ[μ.restrict {ω | τ ω ≤ σ ω}]
  μ[f|hτ.measurableSpace] := by
  sorry
