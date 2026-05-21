import Mathlib

/-- If `μ` is invariant under two commuting ergodic group actions, then the
product action is also ergodic. -/
lemma ergodicSMul_of_commuting_actions
    {G H α : Type*} [Group G] [Group H] [Mul α]
    [MulAction G α] [MulAction H α] [MeasurableSpace α]
    (μ : Measure α)
    [SMulInvariantMeasure G α μ] [SMulInvariantMeasure H α μ]
    [ErgodicSMul G α μ] [ErgodicSMul H α μ]
    (h_comm : ∀ g h x, g • (h • x) = h • (g • x)) :
    ErgodicSMul (G × H) α μ := by
  sorry
