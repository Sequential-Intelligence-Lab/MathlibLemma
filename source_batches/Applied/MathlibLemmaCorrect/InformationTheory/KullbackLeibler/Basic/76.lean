import Mathlib

/-- Chernoff information is upper bounded by KL divergence. -/
lemma InformationTheory.chernoff_le_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [ProbabilityTheory.IsProbabilityMeasure μ]
    [ProbabilityTheory.IsProbabilityMeasure ν] :
    ProbabilityTheory.chernoffInformation μ ν
      ≤ (InformationTheory.klDiv μ ν).toReal := by
  sorry
