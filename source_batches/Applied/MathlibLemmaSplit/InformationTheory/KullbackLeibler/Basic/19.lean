import Mathlib

/-- Symmetry of KL divergence implies equality of Radon–Nikodym derivatives. -/
lemma InformationTheory.rnDeriv_eq_of_klDiv_symm
    {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α} [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (h : InformationTheory.klDiv μ ν = InformationTheory.klDiv ν μ)
    (hμν : μ ≪ ν) (hνμ : ν ≪ μ) :
    μ.rnDeriv ν =ᵐ[ν] 1 := by
  sorry
