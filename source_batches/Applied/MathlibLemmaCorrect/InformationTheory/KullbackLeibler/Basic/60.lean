import Mathlib

/-- KL divergence is nondecreasing under refinement of conditioning sigma-algebras. -/
lemma InformationTheory.klDiv_conditional_mono
    {α : Type*} [MeasurableSpace α]
    (m₁ m₂ : MeasurableSpace α) (h : m₁ ≤ m₂)
    (μ ν : Measure α) :
    InformationTheory.klDiv (μ.trim m₁) (ν.trim m₁)
      ≤ InformationTheory.klDiv (μ.trim m₂) (ν.trim m₂) := by
  sorry
