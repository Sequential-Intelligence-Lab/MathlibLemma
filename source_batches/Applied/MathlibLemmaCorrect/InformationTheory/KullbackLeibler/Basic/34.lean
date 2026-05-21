import Mathlib

/-- Monotone convergence of KL divergence along an increasing sequence of finite partitions. -/
lemma InformationTheory.klDiv_monotone_partitions
    {α : Type*} [MeasurableSpace α]
    (μ ν : Measure α) [InformationTheory.IsFiniteMeasure μ] [InformationTheory.IsFiniteMeasure ν]
    (π : ℕ → Finset (Set α))
    (hpart : ∀ n, IsPartition (π n))
    (hmono : ∀ n, π n ⊆ π (n+1)) :
    Monotone (fun n ↦
      InformationTheory.klDiv
        (Measure.ofFinsetPartition μ (π n))
        (Measure.ofFinsetPartition ν (π n))) := by
  sorry
