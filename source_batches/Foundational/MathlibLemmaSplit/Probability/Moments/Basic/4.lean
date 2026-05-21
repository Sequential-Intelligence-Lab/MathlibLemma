import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma moment_smul_measure'
    {Ω : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω} (c : ℝ≥0∞) {X : Ω → ℝ} {p : ℕ} :
    ProbabilityTheory.moment X p (c • μ) = c.toReal * ProbabilityTheory.moment X p μ := by
  sorry
