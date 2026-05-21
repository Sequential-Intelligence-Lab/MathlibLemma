import Mathlib

/-- KL divergence between identical product measures splits as sum. -/
lemma InformationTheory.klDiv_prod_eq_add
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure α) (ν₁ ν₂ : Measure β)
    [InformationTheory.IsFiniteMeasure μ₁] [InformationTheory.IsFiniteMeasure μ₂]
    [InformationTheory.IsFiniteMeasure ν₁] [InformationTheory.IsFiniteMeasure ν₂]
    (h_ind₁ : (μ₁.prod ν₁) = μ₁.prod ν₁)
    (h_ind₂ : (μ₂.prod ν₂) = μ₂.prod ν₂) :
    InformationTheory.klDiv (μ₁.prod ν₁) (μ₂.prod ν₂) =
      InformationTheory.klDiv μ₁ μ₂ + InformationTheory.klDiv ν₁ ν₂ := by
  sorry
