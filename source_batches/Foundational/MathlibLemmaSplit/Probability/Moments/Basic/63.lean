import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma mgf_le_exp_mul_moment1
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    {X : Ω → ℝ} {t : ℝ}
    (hX : 0 ≤ᵐ[μ] X) :
    ProbabilityTheory.mgf X μ t ≤
      Real.exp (t * μ[X]) := by
  sorry

/-! ### Brainstormed lemmas about `cgf` -/
