import Mathlib

/-- KL divergence of independent product of probability measures. -/
lemma InformationTheory.klDiv_independent_product
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure α) (ν₁ ν₂ : Measure β)
    [ProbabilityTheory.IsProbabilityMeasure μ₁]
    [ProbabilityTheory.IsProbabilityMeasure μ₂]
    [ProbabilityTheory.IsProbabilityMeasure ν₁]
    [ProbabilityTheory.IsProbabilityMeasure ν₂] :
    InformationTheory.klDiv (μ₁.prod ν₁) (μ₂.prod ν₂)
      = InformationTheory.klDiv μ₁ μ₂ + InformationTheory.klDiv ν₁ ν₂ := by
  sorry
