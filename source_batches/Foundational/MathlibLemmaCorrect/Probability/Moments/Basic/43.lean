import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma centralMoment_dirac
    {Ω : Type*} [MeasurableSingletonClass Ω] {m : MeasurableSpace Ω}
    {ω : Ω} {p : ℕ} (X : Ω → ℝ) :
    ProbabilityTheory.centralMoment X p (Measure.dirac ω) = 0 := by
  sorry
