import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_sum_measure_nonneg
    {Ω ι : Type*} {m : MeasurableSpace Ω}
    {μ : ι → Measure Ω} {X : Ω → ℝ} {t : ℝ}
    (hμ : Integrable (fun ω ↦ Real.exp (t * X ω)) (Measure.sum μ)) :
    ProbabilityTheory.mgf X (Measure.sum μ) t =
      ∑' i, ProbabilityTheory.mgf X (μ i) t := by
  sorry
