import Mathlib

/-- If KL divergence is zero between conditionals, then the conditional kernels are equal a.e. -/
lemma InformationTheory.condKernel_eq_of_klDiv_zero
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure (α × β))
    (K₁ K₂ : α → Measure β)
    (h₁ : μ = Measure.bind μ.fst K₁)
    (h₂ : μ = Measure.bind μ.fst K₂)
    (h0 : ∀ᵐ x ∂μ.fst, InformationTheory.klDiv (K₁ x) (K₂ x) = 0) :
    ∀ᵐ x ∂μ.fst, K₁ x = K₂ x := by
  sorry
