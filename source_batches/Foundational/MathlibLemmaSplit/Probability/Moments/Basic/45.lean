import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_integrable_iff
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ} :
    (Integrable (fun ω ↦ Real.exp (t * X ω)) μ) ↔
      ProbabilityTheory.mgf X μ t ≠ 0 ∨ μ = 0 := by
  sorry
