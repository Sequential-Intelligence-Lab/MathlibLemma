import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_smul_measure_nonneg
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ} (c : ℝ≥0∞) :
    ProbabilityTheory.mgf X (c • μ) t =
      c.toReal * ProbabilityTheory.mgf X μ t := by
  sorry
