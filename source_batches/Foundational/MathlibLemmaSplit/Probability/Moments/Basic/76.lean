import Mathlib


/-! ### Brainstormed lemmas about `moment` -/
lemma iIndepFun.mgf_sum'
    {Ω ι : Type*} {m : MeasurableSpace Ω} {μ : Measure Ω}
    {X : ι → Ω → ℝ} (h_indep : ProbabilityTheory.iIndepFun X μ)
    (h_meas : ∀ i, Measurable (X i))
    (s : Finset ι) (t : ℝ) :
    ProbabilityTheory.mgf (∑ i ∈ s, X i) μ t =
      ∏ i ∈ s, ProbabilityTheory.mgf (X i) μ t := by
  sorry
