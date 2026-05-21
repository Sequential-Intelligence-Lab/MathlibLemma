import Mathlib

/-- KL divergence is invariant under adding the same finite measure on both sides. -/
lemma InformationTheory.klDiv_add_same {α : Type*} [MeasurableSpace α]
    (μ ν ρ : Measure α)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    [InformationTheory.IsFiniteMeasure ρ]
    (hμρ : μ ⟂ ρ) (hνρ : ν ⟂ ρ) :
    InformationTheory.klDiv (μ + ρ) (ν + ρ) = InformationTheory.klDiv μ ν := by
  sorry
