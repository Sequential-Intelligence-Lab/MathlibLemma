import Mathlib

lemma variance_condexp_eq_zero_of_measurable
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {m' : MeasurableSpace Ω} (hm' : m' ≤ mΩ)
    {X : Ω → ℝ} (hX : AEMeasurable X μ) (hXm : Measurable[m'] X) :
    ProbabilityTheory.variance (MeasureTheory.condexp m' μ X) μ =
      ProbabilityTheory.variance X μ := by
  sorry
