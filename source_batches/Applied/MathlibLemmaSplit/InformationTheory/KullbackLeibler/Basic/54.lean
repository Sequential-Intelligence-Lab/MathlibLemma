import Mathlib

/-- KL divergence is invariant under adding a μ-null measure to ν. -/
lemma InformationTheory.klDiv_add_null_right
    {α : Type*} [MeasurableSpace α]
    (μ ν ρ : Measure α)
    (hμρ : μ ≪ ρ) (hnρ : ρ = 0) :
    InformationTheory.klDiv μ (ν + ρ) = InformationTheory.klDiv μ ν := by
  sorry
