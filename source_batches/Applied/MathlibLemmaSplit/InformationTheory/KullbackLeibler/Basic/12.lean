import Mathlib

/-- KL divergence between product measures is bounded by sum of marginals' KL divergence. -/
lemma InformationTheory.klDiv_prod_le
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure α) (ν₁ ν₂ : Measure β)
    [InformationTheory.IsFiniteMeasure μ₁] [InformationTheory.IsFiniteMeasure μ₂]
    [InformationTheory.IsFiniteMeasure ν₁] [InformationTheory.IsFiniteMeasure ν₂] :
    InformationTheory.klDiv (μ₁.prod ν₁) (μ₂.prod ν₂)
      ≤ InformationTheory.klDiv μ₁ μ₂ + InformationTheory.klDiv ν₁ ν₂ := by
  sorry
