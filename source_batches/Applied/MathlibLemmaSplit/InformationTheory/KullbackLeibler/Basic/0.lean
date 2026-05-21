import Mathlib

/-- Symmetry of Kullback-Leibler divergence if and only if the measures are equal. -/
lemma InformationTheory.klDiv_symm_iff_eq {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν = InformationTheory.klDiv ν μ ↔ μ = ν := by
  sorry
