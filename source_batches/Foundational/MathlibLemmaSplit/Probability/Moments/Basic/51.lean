import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_symm_neg
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X : Ω → ℝ} :
    ProbabilityTheory.mgf (-X) μ = fun t ↦ ProbabilityTheory.mgf X μ (-t) := by
  sorry
