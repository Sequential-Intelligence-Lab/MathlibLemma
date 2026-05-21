import Mathlib

/-- KL divergence is zero iff its real part is zero for finite measures. -/
lemma InformationTheory.klDiv_eq_zero_iff_toReal_eq_zero {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν = 0 ↔ (InformationTheory.klDiv μ ν).toReal = 0 := by
  sorry
