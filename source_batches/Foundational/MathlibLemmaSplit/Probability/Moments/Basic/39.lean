import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_abs_even
    {Ω : Type*} {m : MeasurableSpace Ω}
    {X : Ω → ℝ} {p : ℕ} {μ : Measure Ω} (hp : Even p) :
    ProbabilityTheory.centralMoment (fun ω ↦ |X ω|) p μ =
      ProbabilityTheory.centralMoment X p μ := by
  sorry
