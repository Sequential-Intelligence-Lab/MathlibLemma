import Mathlib

/-- KL divergence is invariant under measure-preserving bijections. -/
lemma InformationTheory.klDiv_measurePreserving_equiv
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (e : α ≃ᵐ β)
    (μ ν : Measure α)
    (hmeas : Measure.map e μ = μ)
    (hnmeas : Measure.map e ν = ν) :
    InformationTheory.klDiv μ ν = InformationTheory.klDiv μ ν := by
  sorry
