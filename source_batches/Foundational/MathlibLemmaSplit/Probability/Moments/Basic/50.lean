import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_pos_iff_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    {X : Ω → ℝ} {t : ℝ} :
    0 < ProbabilityTheory.mgf X μ t ↔
      Integrable (fun ω ↦ Real.exp (t * X ω)) μ := by
  sorry
