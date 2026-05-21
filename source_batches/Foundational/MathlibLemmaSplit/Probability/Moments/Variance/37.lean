import Mathlib

lemma variance_sum_le [IsFiniteMeasure μ] {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {ι : Type*} [Fintype ι]
    {X : ι → Ω → ℝ} (hX : ∀ i, ProbabilityTheory.MemLp (X i) 2 μ) :
    ProbabilityTheory.variance (fun ω => ∑ i, X i ω) μ ≤
      (∑ i, Real.sqrt (ProbabilityTheory.variance (X i) μ)) ^ 2 := by
  sorry
