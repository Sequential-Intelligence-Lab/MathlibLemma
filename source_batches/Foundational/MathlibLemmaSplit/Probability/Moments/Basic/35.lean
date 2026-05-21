import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_const_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {p : ℕ} {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    (c : ℝ) :
    ProbabilityTheory.centralMoment (fun _ : Ω ↦ c) p μ = 0 := by
  sorry
