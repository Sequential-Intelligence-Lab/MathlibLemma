import Mathlib

/-- KL divergence is monotone in the second argument under domination. -/
lemma InformationTheory.klDiv_mono_right {α : Type*} [MeasurableSpace α]
    {μ ν₁ ν₂ : Measure α} [InformationTheory.IsFiniteMeasure μ]
    (h : ν₁ ≪ ν₂) :
    InformationTheory.klDiv μ ν₂ ≤ InformationTheory.klDiv μ ν₁ := by
  sorry
