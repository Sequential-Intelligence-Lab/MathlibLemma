import Mathlib

/-- If a measurable set is invariant under a subgroup `H` and the subgroup action
is ergodic with respect to `μ.restrict s`, then the set has full or zero measure. -/
lemma ergodicSMul_subgroup_restrict_null_or_full
    {G α : Type*} [Group G] [MulAction G α] [MeasurableSpace α]
    (μ : Measure α) (H : Subgroup G)
    [SMulInvariantMeasure G α μ]
    [ErgodicSMul H α (μ.restrict s)]
    {s : Set α} (hs : MeasurableSet s)
    (h_invar : ∀ h : H, (h • ·) ⁻¹' s =ᵐ[μ] s) :
    μ s = 0 ∨ μ s = μ univ := by
  sorry
