import Mathlib

/-- KL divergence is zero iff the Radon–Nikodym derivative is a.e. 1. -/
lemma InformationTheory.klDiv_eq_zero_iff_rnDeriv_eq_one
    {α : Type*} [MeasurableSpace α]
    {μ ν : Measure α} [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (hμν : μ ≪ ν) (hνμ : ν ≪ μ) :
    InformationTheory.klDiv μ ν = 0 ↔ μ.rnDeriv ν =ᵐ[ν] 1 := by
  sorry
