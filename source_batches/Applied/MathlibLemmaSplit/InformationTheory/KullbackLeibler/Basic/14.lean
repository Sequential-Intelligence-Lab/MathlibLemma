import Mathlib

/-- Symmetry of KL divergence fails unless densities coincide a.e. -/
lemma InformationTheory.klDiv_eq_klDiv_symm_iff
    {α : Type*} [MeasurableSpace α] {μ ν : Measure α}
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν = InformationTheory.klDiv ν μ ↔
      (μ.rnDeriv ν =ᵐ[ν] 1 ∧ ν.rnDeriv μ =ᵐ[μ] 1) := by
  sorry
