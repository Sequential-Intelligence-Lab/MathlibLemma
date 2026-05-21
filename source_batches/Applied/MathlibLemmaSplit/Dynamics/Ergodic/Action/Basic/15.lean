import Mathlib

/-- If the action of `G` is ergodic and a subgroup `H` has a dense orbit for almost
every point, then the `H`-action is also ergodic. -/
lemma ergodicSMul_subgroup_of_dense_orbits
    {G α : Type*} [TopologicalSpace α] [MeasurableSpace α]
    [Group G] [MulAction G α] [SMulInvariantMeasure G α μ]
    (μ : Measure α) [ErgodicSMul G α μ]
    (H : Subgroup G)
    (h_dense : ∀ᵐ x ∂μ, Closure (H.orbit x) = univ) :
    ErgodicSMul H α μ := by
  sorry
