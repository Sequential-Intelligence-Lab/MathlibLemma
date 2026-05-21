import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_const'
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (c : ℝ) {p : ℕ} :
    ProbabilityTheory.moment (fun _ : Ω ↦ c) p μ =
      μ.real Set.univ * c ^ p := by
  sorry
