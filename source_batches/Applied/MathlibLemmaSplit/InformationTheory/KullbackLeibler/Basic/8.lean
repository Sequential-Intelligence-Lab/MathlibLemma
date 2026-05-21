import Mathlib

/-- KL divergence of two probability measures equals the integral of the log-likelihood ratio. -/
lemma InformationTheory.toReal_klDiv_prob {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α} [ProbabilityTheory.IsProbabilityMeasure μ]
    [ProbabilityTheory.IsProbabilityMeasure ν]
    (hμν : μ ≪ ν) (h_int : MeasureTheory.Integrable (InformationTheory.llr μ ν) μ) :
    (InformationTheory.klDiv μ ν).toReal =
      ∫ x, InformationTheory.llr μ ν x ∂μ := by
  sorry
