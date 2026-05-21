import Mathlib

/-- Triangle inequality-like bound for KL divergence (asymmetric). -/
lemma InformationTheory.klDiv_triangle_like
    {α : Type*} [MeasurableSpace α]
    (μ ν ρ : Measure α) [InformationTheory.IsFiniteMeasure μ]
    [InformationTheory.IsFiniteMeasure ν] [InformationTheory.IsFiniteMeasure ρ] :
    (InformationTheory.klDiv μ ρ).toReal
      ≤ (InformationTheory.klDiv μ ν).toReal
        + (InformationTheory.klDiv ν ρ).toReal := by
  sorry
