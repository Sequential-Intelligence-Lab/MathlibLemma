import Mathlib

/-- Nonnegativity of the real-valued KL divergence for finite measures. -/
lemma InformationTheory.toReal_klDiv_nonneg {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    0 ≤ (InformationTheory.klDiv μ ν).toReal := by
  sorry
