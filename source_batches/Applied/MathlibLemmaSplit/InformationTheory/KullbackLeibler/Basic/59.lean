import Mathlib

/-- Equality case in data-processing inequality: recovery map implies equality of KL divergence. -/
lemma InformationTheory.klDiv_map_eq_of_markov_kernel_injective
    {α β : Type*} [MeasurableSpace α] [MeasurableSpace β]
    (K : α → Measure β)
    (hMarkov : ∀ x, ProbabilityTheory.IsProbabilityMeasure (K x))
    (μ ν : Measure α)
    (hrec : ∀ ρ : Measure β, ∃ L : β → Measure α,
      ProbabilityTheory.IsProbabilityMeasure (L (Classical.choice ⟨(Classical.arbitrary β)⟩)) ∧
      (Measure.bind (Measure.bind μ K) L) = μ ∧
      (Measure.bind (Measure.bind ν K) L) = ν) :
    InformationTheory.klDiv (Measure.bind μ K) (Measure.bind ν K)
      = InformationTheory.klDiv μ ν := by
  sorry
