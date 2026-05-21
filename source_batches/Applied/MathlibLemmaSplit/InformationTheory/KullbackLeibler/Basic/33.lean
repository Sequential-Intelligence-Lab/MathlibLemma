import Mathlib

/-- KL divergence is invariant under restriction to a set with positive mass. -/
lemma InformationTheory.klDiv_restrict_normalized
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (s : Set α)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (hμs : μ s ≠ 0) (hνs : ν s ≠ 0) :
    InformationTheory.klDiv
        ((μ s)⁻¹ • μ.restrict s)
        ((ν s)⁻¹ • ν.restrict s)
      ≤ InformationTheory.klDiv μ ν := by
  sorry
