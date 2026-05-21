import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma cgf_add_const_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} [ProbabilityTheory.IsProbabilityMeasure μ]
    {X : Ω → ℝ} (c t : ℝ)
    (hint : Integrable (fun ω ↦ Real.exp (t * X ω)) μ) :
    ProbabilityTheory.cgf (fun ω ↦ X ω + c) μ t =
      ProbabilityTheory.cgf X μ t + t * c := by
  sorry

/-! ### Brainstormed lemmas: independence and sums -/
