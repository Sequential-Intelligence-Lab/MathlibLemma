import Mathlib

/-- KL divergence between two measures with equal support is finite. -/
lemma InformationTheory.klDiv_lt_top_of_same_support
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α)
    (h : μ.support = ν.support)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν < ∞ := by
  sorry
