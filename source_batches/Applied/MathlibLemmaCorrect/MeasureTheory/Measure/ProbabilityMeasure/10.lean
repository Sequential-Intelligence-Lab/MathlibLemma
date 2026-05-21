import Mathlib

/-- For a probability measure, the measure of any set is at most `1` (as an `ℝ≥0∞`). -/
lemma ProbabilityMeasure.measure_le_one_ennreal
    {Ω : Type*} [MeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω) (s : Set Ω) :
    (μ : Measure Ω) s ≤ 1 := by
  sorry
