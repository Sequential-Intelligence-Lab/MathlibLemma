import Mathlib

/-- KL divergence is invariant under adding a ν-null measure to μ. -/
lemma InformationTheory.klDiv_add_null_left
    {α : Type*} [MeasurableSpace α]
    (μ ν ρ : Measure α)
    (hρ : ρ ≪ ν) (hnρ : ρ = 0) :
    InformationTheory.klDiv (μ + ρ) ν = InformationTheory.klDiv μ ν := by
  sorry
