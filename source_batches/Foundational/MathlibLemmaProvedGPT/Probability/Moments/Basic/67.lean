import Mathlib

/-! ### Brainstormed lemmas about `moment` -/
lemma cgf_const_prob
    {Ω : Type*} {m : MeasurableSpace Ω}
    (μ : MeasureTheory.Measure Ω)
    [MeasureTheory.IsProbabilityMeasure μ]
    (c t : ℝ) :
    ProbabilityTheory.cgf (fun _ : Ω ↦ c) μ t = t * c := by
  -- Unfold `cgf`, evaluate the integral of a constant under a probability measure,
  -- and simplify `log (exp _)`.
  simp [ProbabilityTheory.cgf, mul_comm, mul_left_comm, mul_assoc]