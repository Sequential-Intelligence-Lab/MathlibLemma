import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_eq_zero_iff_not_integrable
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ} :
    ProbabilityTheory.mgf X μ t = 0 ↔
      ¬ Integrable (fun ω ↦ Real.exp (t * X ω)) μ := by
  sorry
