import Mathlib

/-- KL divergence is monotone in the first argument under domination. -/
lemma InformationTheory.klDiv_mono_left {α : Type*} [MeasurableSpace α]
    {μ₁ μ₂ ν : Measure α} [InformationTheory.IsFiniteMeasure ν]
    (h : μ₁ ≪ μ₂) :
    InformationTheory.klDiv μ₁ ν ≤ InformationTheory.klDiv μ₂ ν := by
  sorry
