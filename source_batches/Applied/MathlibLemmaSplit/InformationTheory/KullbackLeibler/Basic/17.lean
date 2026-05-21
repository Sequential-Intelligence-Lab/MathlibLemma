import Mathlib

/-- KL divergence is lower semicontinuous w.r.t. weak convergence of probability measures. -/
lemma InformationTheory.klDiv_lowerSemicontinuous_weak
    {α : Type*} [TopologicalSpace α] [MeasurableSpace α]
    [BorelSpace α]
    (ν : Measure α) [ProbabilityTheory.IsProbabilityMeasure ν] :
    LowerSemicontinuous (fun μ : Measure α ↦
      (InformationTheory.klDiv μ ν).toReal) := by
  sorry
