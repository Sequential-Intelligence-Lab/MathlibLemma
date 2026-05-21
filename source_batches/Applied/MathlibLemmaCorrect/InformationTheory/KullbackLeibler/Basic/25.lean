import Mathlib

/-- Lower bound of KL divergence by squared total variation (Pinsker-type inequality). -/
lemma InformationTheory.pinsker_lowerBound
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    (Measure.dist μ ν) ^ 2
      ≤ 2 * (InformationTheory.klDiv μ ν).toReal := by
  sorry
