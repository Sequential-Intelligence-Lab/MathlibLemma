import Mathlib

lemma variance_sum_indep [IsFiniteMeasure μ] {Ω : Type*} {mΩ : MeasurableSpace Ω}
    {μ : Measure Ω} {ι : Type*} [Fintype ι]
    {X : ι → Ω → ℝ} (hX : ∀ i, ProbabilityTheory.MemLp (X i) 2 μ)
    (hind : Set.Pairwise (Set.univ : Set ι) fun i j => X i ⟂ᵢ[μ] X j) :
    ProbabilityTheory.variance (fun ω => ∑ i, X i ω) μ =
      ∑ i, ProbabilityTheory.variance (X i) μ := by
  sorry
