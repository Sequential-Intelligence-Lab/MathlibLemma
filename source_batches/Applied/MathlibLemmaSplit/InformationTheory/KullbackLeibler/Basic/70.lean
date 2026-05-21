import Mathlib

/-- KL divergence is lower bounded by squared Hellinger distance up to a constant. -/
lemma InformationTheory.hellinger_sq_le_c_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    ProbabilityTheory.hellinger μ ν ^ 2
      ≤ 4 * (InformationTheory.klDiv μ ν).toReal := by
  sorry
