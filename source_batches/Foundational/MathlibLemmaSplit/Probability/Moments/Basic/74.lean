import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma IndepFun.mgf_mul
    {Ω : Type*} {m : MeasurableSpace Ω}
    {μ : Measure Ω} {X Y : Ω → ℝ} {t : ℝ}
    (h_indep : ProbabilityTheory.IndepFun X Y μ)
    (hX : AEStronglyMeasurable (fun ω ↦ Real.exp (t * X ω)) μ)
    (hY : AEStronglyMeasurable (fun ω ↦ Real.exp (t * Y ω)) μ) :
    ProbabilityTheory.mgf (fun ω ↦ X ω + Y ω) μ t =
      ProbabilityTheory.mgf X μ t * ProbabilityTheory.mgf Y μ t := by
  sorry
