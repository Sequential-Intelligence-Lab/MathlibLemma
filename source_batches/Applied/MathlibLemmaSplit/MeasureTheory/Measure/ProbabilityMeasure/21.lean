import Mathlib

/-- A probability measure on a compact type is tight. -/
lemma ProbabilityMeasure.tight_of_compact
    {Ω : Type*} [TopologicalSpace Ω] [CompactSpace Ω]
    [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) :
    ∀ ε > (0 : ℝ≥0∞), ∃ K : Set Ω, IsCompact K ∧
      (μ : Measure Ω) Kᶜ ≤ ε := by
  sorry
