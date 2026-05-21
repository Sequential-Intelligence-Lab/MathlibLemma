import Mathlib

/-- If KL divergence is finite, then the log-likelihood ratio is μ-integrable. -/
lemma InformationTheory.integrable_llr_of_klDiv_ne_top
    {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α} [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (h : InformationTheory.klDiv μ ν ≠ ∞) :
    MeasureTheory.Integrable (InformationTheory.llr μ ν) μ := by
  sorry
