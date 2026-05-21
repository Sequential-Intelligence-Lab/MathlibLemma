import Mathlib

lemma evariance_indicator_le_of_bounded [IsProbabilityMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {s : Set Ω} {C : ℝ}
    (hX : AEMeasurable X μ) (hs : MeasurableSet s)
    (hbound : ∀ᵐ ω ∂μ, ω ∈ s → |X ω| ≤ C) :
    ProbabilityTheory.evariance (s.indicator X) μ ≤ (ENNReal.ofReal (C ^ 2)) := by
  sorry
