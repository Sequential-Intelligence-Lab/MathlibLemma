import Mathlib

lemma evariance_indicator {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {s : Set Ω} (hs : MeasurableSet s) (X : Ω → ℝ) :
    ProbabilityTheory.evariance (s.indicator X) μ =
      ∫⁻ ω, ‖s.indicator X ω - μ[s.indicator X]‖ₑ ^ 2 ∂μ := by
  sorry
