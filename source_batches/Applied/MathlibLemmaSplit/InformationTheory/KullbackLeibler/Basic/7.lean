import Mathlib

/-- KL divergence between zero and a nonzero finite measure is the mass of the second one. -/
lemma InformationTheory.klDiv_zero_left_toReal {α : Type*} [MeasurableSpace α]
    (ν : Measure α) [InformationTheory.IsFiniteMeasure ν] :
    (InformationTheory.klDiv 0 ν).toReal = ν.real Set.univ := by
  sorry
