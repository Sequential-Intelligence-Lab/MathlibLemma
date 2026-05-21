import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_dirac_point
    {Ω : Type*} [MeasurableSingletonClass Ω]
    {m : MeasurableSpace Ω} {ω : Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.mgf X (Measure.dirac ω) t =
      Real.exp (t * X ω) := by
  sorry
