import Mathlib

lemma evariance_indicator_le_evariance {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {s : Set Ω} (hs : MeasurableSet s) (X : Ω → ℝ) :
    ProbabilityTheory.evariance (s.indicator X) μ ≤ ProbabilityTheory.evariance X μ := by
  sorry
