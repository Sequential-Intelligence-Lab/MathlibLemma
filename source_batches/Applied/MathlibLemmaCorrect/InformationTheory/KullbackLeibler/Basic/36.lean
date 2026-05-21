import Mathlib

/-- Chain rule for KL divergence on product spaces with conditional measures. -/
lemma InformationTheory.klDiv_chain_rule
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure (α × β))
    [InformationTheory.IsFiniteMeasure μ₁] [InformationTheory.IsFiniteMeasure μ₂] :
    (InformationTheory.klDiv μ₁ μ₂).toReal =
      (InformationTheory.klDiv μ₁.fst μ₂.fst).toReal +
      ∫ x, (InformationTheory.klDiv (Measure.condKernel μ₁ x)
          (Measure.condKernel μ₂ x)).toReal ∂μ₁.fst := by
  sorry
