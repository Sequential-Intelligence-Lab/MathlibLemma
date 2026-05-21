import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_eq_integral
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.mgf X μ t =
      μ[fun ω ↦ Real.exp (t * X ω)] := by
  sorry
