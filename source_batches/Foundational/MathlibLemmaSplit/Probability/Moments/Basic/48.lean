import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_nonneg' {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} {t : ℝ} :
    0 ≤ ProbabilityTheory.mgf X μ t := by
  sorry
