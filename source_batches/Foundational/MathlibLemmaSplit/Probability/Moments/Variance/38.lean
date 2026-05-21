import Mathlib

lemma variance_sum_le_sum_variance [IsFiniteMeasure μ]
    {Ω : Type*} {mΩ : MeasurableSpace Ω} {μ : Measure Ω}
    {ι : Type*} [Fintype ι] {X : ι → Ω → ℝ}
    (hX : ∀ i, ProbabilityTheory.MemLp (X i) 2 μ) :
    ProbabilityTheory.variance (fun ω => ∑ i, X i ω) μ ≤
      (Finset.univ.sum fun i => ProbabilityTheory.variance (X i) μ) * (Fintype.card ι) := by
  sorry
