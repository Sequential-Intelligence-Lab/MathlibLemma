import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma iIndepFun.cgf_sum'
    {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : ι → Ω → ℝ} (h_indep : ProbabilityTheory.iIndepFun X μ)
    (h_meas : ∀ i, Measurable (X i))
    {s : Finset ι} (t : ℝ)
    (h_int : ∀ i ∈ s, Integrable (fun ω ↦ Real.exp (t * X i ω)) μ) :
    ProbabilityTheory.cgf (∑ i ∈ s, X i) μ t =
      ∑ i ∈ s, ProbabilityTheory.cgf (X i) μ t := by
  sorry
