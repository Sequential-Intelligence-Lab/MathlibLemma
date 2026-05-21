import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_zero_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {p : ℕ} {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ] :
    ProbabilityTheory.centralMoment (fun _ : Ω ↦ 0) p μ = 0 := by
  sorry
