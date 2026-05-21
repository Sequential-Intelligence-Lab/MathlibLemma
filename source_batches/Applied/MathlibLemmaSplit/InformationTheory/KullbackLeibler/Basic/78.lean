import Mathlib

/-- KL divergence is additive under independent repetitions. -/
lemma InformationTheory.klDiv_pow_product
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α)
    [ProbabilityTheory.IsProbabilityMeasure μ]
    [ProbabilityTheory.IsProbabilityMeasure ν]
    (n : ℕ) :
    InformationTheory.klDiv (Measure.pi (fun (_ : Fin n) ↦ μ))
      (Measure.pi (fun (_ : Fin n) ↦ ν))
      = n • InformationTheory.klDiv μ ν := by
  sorry
