import Mathlib

/-- KL divergence between mutually absolutely continuous measures is symmetric iff densities equal. -/
lemma InformationTheory.klDiv_symm_iff_rnDeriv_eq
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) (hμν : μ ≪ ν) (hνμ : ν ≪ μ)
    [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν] :
    InformationTheory.klDiv μ ν = InformationTheory.klDiv ν μ
      ↔ μ.rnDeriv ν =ᵐ[ν] ν.rnDeriv μ := by
  sorry
