import Mathlib

/-- KL divergence is strictly positive for unequal finite measures. -/
lemma InformationTheory.klDiv_pos_of_ne {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α} [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (hμν : μ ≠ ν) :
    0 < (InformationTheory.klDiv μ ν).toReal := by
  sorry
