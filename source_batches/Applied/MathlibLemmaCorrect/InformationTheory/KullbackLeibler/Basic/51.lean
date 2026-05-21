import Mathlib

/-- If KL divergence is finite, then μ is absolutely continuous with respect to ν. -/
lemma InformationTheory.ac_of_klDiv_ne_top
    {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α}
    (h : InformationTheory.klDiv μ ν ≠ ∞) :
    μ ≪ ν := by
  sorry
