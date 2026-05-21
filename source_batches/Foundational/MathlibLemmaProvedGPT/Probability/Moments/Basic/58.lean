import Mathlib

/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_dirac_point
    {Ω : Type*} [MeasurableSpace Ω] [MeasurableSingletonClass Ω]
    {ω : Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.mgf X (MeasureTheory.Measure.dirac ω) t =
      Real.exp (t * X ω) := by
  -- Unfold the definition of mgf
  dsimp [ProbabilityTheory.mgf]
  -- Integral of a function w.r.t. a Dirac measure is its value at the point
  simpa using
    (Measure.integral_dirac (fun x : Ω => Real.exp (t * X x)) ω)