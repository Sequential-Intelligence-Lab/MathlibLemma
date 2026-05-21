import Mathlib

/-- KL divergence of normalized measures equals KL divergence of measures plus log masses. -/
lemma InformationTheory.klDiv_normalized
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (hμ : μ ≠ 0) (hν : ν ≠ 0) :
    InformationTheory.klDiv
        ((μ.real Set.univ)⁻¹ • μ)
        ((ν.real Set.univ)⁻¹ • ν)
      = InformationTheory.klDiv μ ν
        + ENNReal.ofReal (Real.log (μ.real Set.univ / ν.real Set.univ)) := by
  sorry
