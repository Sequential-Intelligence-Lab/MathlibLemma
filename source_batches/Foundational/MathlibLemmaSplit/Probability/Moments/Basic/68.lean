import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma cgf_zero_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    (t : ℝ) :
    ProbabilityTheory.cgf (fun _ : Ω ↦ 0) μ t = 0 := by
  sorry
