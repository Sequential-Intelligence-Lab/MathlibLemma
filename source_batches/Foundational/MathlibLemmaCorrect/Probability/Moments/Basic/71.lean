import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma exp_cgf_eq_mgf
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [NeZero μ]
    {X : Ω → ℝ} {t : ℝ}
    (hint : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    Real.exp (ProbabilityTheory.cgf X μ t) =
      ProbabilityTheory.mgf X μ t := by
  sorry
