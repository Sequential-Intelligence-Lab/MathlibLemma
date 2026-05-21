import Mathlib

/-- KL divergence between two finite measures is finite. -/
lemma InformationTheory.klDiv_lt_top_of_isFinite {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν < ∞ := by
  sorry
