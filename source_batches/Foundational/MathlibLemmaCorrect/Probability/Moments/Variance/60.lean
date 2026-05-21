import Mathlib

lemma variance_condexp_le [IsFiniteMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {m' : MeasurableSpace Ω} [hm' : m' ≤ mΩ]
    {X : Ω → ℝ} (hX : ProbabilityTheory.MemLp X 2 μ) :
    ProbabilityTheory.variance (MeasureTheory.condexp m' μ X) μ ≤
      ProbabilityTheory.variance X μ := by
  sorry
