import Mathlib

/-- If KL divergence is bounded by ε, then total variation is bounded by √(2ε). -/
lemma InformationTheory.dist_le_sqrt_two_mul_klDiv
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    Measure.dist μ ν
      ≤ Real.sqrt (2 * (InformationTheory.klDiv μ ν).toReal) := by
  sorry
