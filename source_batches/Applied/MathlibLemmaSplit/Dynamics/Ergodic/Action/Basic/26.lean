import Mathlib

/-- If a group action is ergodic, then every invariant finite partition of `α`
has exactly one part of positive measure. -/
lemma ergodicSMul_partition_single_positive
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {ι : Type*} [Fintype ι] (P : ι → Set α)
    (hP_meas : ∀ i, MeasurableSet (P i))
    (hP_disj : Pairwise (Disjoint on P))
    (hP_cover : (⋃ i, P i) = univ)
    (hP_invar : ∀ g i, (g • ·) ⁻¹' P i =ᵐ[μ] P i) :
    ∃! i, μ (P i) ≠ 0 := by
  sorry
