import Mathlib

/-- KL divergence equals zero on each independent component iff the joint measures are equal. -/
lemma InformationTheory.klDiv_prod_eq_zero_iff
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ₁ μ₂ : Measure α) (ν₁ ν₂ : Measure β)
    [InformationTheory.IsFiniteMeasure μ₁] [InformationTheory.IsFiniteMeasure μ₂]
    [InformationTheory.IsFiniteMeasure ν₁] [InformationTheory.IsFiniteMeasure ν₂] :
    InformationTheory.klDiv (μ₁.prod ν₁) (μ₂.prod ν₂) = 0
      ↔ InformationTheory.klDiv μ₁ μ₂ = 0 ∧
         InformationTheory.klDiv ν₁ ν₂ = 0 := by
  sorry
