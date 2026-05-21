import Mathlib

/-- KL divergence between finite measures is zero iff measures are equal, real-valued form. -/
lemma InformationTheory.toReal_klDiv_eq_zero_iff_eq {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    (InformationTheory.klDiv μ ν).toReal = 0 ↔ μ = ν := by
  sorry
