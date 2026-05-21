import Mathlib

/-- If a probability measure is supported in a closed set `K`, then the support is contained
in `K`. -/
lemma ProbabilityMeasure.support_subset_of_restrict_univ_eq
    {Ω : Type*} [TopologicalSpace Ω] [MeasurableSpace Ω] [OpensMeasurableSpace Ω]
    (μ : MeasureTheory.ProbabilityMeasure Ω)
    {K : Set Ω} (hK : IsClosed K)
    (hμ : (μ : Measure Ω).restrict K = (μ : Measure Ω)) :
    Measure.support (μ : Measure Ω) ⊆ K := by
  sorry
