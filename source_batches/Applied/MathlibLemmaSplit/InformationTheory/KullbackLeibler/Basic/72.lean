import Mathlib

/-- KL divergence is invariant under completion of the σ-algebra. -/
lemma InformationTheory.klDiv_iSup_comap_subtype
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) :
    InformationTheory.klDiv μ ν =
      InformationTheory.klDiv μ.toOuterMeasure.toMeasure
        ν.toOuterMeasure.toMeasure := by
  sorry
