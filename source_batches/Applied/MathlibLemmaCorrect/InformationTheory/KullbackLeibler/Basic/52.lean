import Mathlib

/-- KL divergence controls Hellinger distance. -/
lemma InformationTheory.hellinger_le_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    ProbabilityTheory.hellinger μ ν ^ 2
      ≤ (InformationTheory.klDiv μ ν).toReal := by
  sorry
