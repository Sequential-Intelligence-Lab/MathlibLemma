import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_abs_even
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    (X : Ω → ℝ) {p : ℕ} (hp : Even p) :
    ProbabilityTheory.moment (fun ω ↦ |X ω|) p μ =
      ProbabilityTheory.moment X p μ := by
  sorry
