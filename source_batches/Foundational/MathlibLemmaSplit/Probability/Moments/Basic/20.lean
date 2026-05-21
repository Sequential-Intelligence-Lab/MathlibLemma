import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_const_prob
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    [ProbabilityTheory.IsProbabilityMeasure μ]
    (c : ℝ) {p : ℕ} :
    ProbabilityTheory.moment (fun _ : Ω ↦ c) p μ = c ^ p := by
  sorry
