import Mathlib

lemma eLpNorm_mono_measure_strict {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ ν : Measure α} {p : ℝ≥0∞} {f : α → E}
    (hμν : ν ≪ μ) (hpos : ∀ᵐ x ∂μ, 0 < ‖f x‖ₑ) :
    eLpNorm f p ν ≤ eLpNorm f p μ := by
  sorry
