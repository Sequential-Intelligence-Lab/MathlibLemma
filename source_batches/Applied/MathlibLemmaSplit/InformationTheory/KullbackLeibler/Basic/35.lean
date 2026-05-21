import Mathlib

/-- Convergence of partition-based KL approximations to the true KL. -/
lemma InformationTheory.klDiv_limit_partitions
    {α : Type*} [MeasurableSpace α] [SeparableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (π : ℕ → Finset (Set α))
    (hpart : ∀ n, IsPartition (π n))
    (hmono : ∀ n, π n ⊆ π (n+1))
    (hgen : σ ≤ ⨆ n, MeasurableSpace.generateFrom (π n : Set (Set α))) :
    Tendsto (fun n ↦
      (InformationTheory.klDiv
        (Measure.ofFinsetPartition μ (π n))
        (Measure.ofFinsetPartition ν (π n))).toReal)
      atTop
      (𝓝 (InformationTheory.klDiv μ ν).toReal) := by
  sorry
