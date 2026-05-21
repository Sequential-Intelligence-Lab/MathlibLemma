import Mathlib

/-- If the action of a semigroup is ergodic and extends to a group action that
is measure-preserving, then the group action is also ergodic. -/
lemma ergodicSMul_group_of_semigroup
    {S G α : Type*} [Semigroup S] [Group G] [MulAction S α] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [SMulInvariantMeasure G α μ]
    [ErgodicSMul S α μ]
    (h_ext : ∀ s : S, ∃ g : G, (fun x => s • x) = fun x => g • x) :
    ErgodicSMul G α μ := by
  sorry
