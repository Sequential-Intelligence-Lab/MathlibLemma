import Mathlib

/-- If a probability measure has compact support, then the support is tight. -/
lemma ProbabilityMeasure.tight_of_compact_support
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    (hK : IsCompact (Measure.support (μ : Measure Ω))) :
    ∀ ε > (0 : ℝ≥0∞), ∃ K : Set Ω, IsCompact K ∧
      (μ : Measure Ω) Kᶜ ≤ ε := by
  sorry
