import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_dirac
    {Ω : Type*} [MeasurableSingletonClass Ω] {m : MeasurableSpace Ω}
    {ω : Ω} {p : ℕ} (X : Ω → ℝ) :
    ProbabilityTheory.moment X p (Measure.dirac ω) =
      (X ω) ^ p := by
  sorry
