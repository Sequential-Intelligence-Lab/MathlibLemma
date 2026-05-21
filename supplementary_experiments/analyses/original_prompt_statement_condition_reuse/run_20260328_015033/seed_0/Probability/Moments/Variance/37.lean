import Mathlib

open scoped BigOperators
open ProbabilityTheory

lemma variance_sum_le
    {Ω : Type*} [mΩ : MeasurableSpace Ω]
    (μ : Measure Ω) [IsFiniteMeasure μ]
    {ι : Type*} [Fintype ι]
    (X : ι → Ω → ℝ)
    (hX : ∀ i, MemLp (X i) 2 μ) :
    variance (fun ω => ∑ i, X i ω) μ ≤
      (∑ i, Real.sqrt (variance (X i) μ)) ^ 2 := by
  sorry