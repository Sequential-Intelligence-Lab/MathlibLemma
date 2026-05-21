import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_two_eq_variance'
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {μ : Measure Ω}
    (hX : AEMeasurable X μ) :
    ProbabilityTheory.centralMoment X 2 μ =
      ProbabilityTheory.variance X μ := by
  sorry
