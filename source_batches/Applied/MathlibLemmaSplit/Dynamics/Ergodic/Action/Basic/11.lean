import Mathlib

/-- For a finite group action that is measure-preserving, ergodicity is equivalent
to every invariant measurable set having measure 0 or 1 (for a probability measure). -/
lemma ergodicSMul_iff_probMeasure_finiteGroup
    {G α : Type*} [Group G] [Fintype G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    (hprob : μ univ = 1)
    [SMulInvariantMeasure G α μ] :
    ErgodicSMul G α μ ↔
      ∀ s : Set α, MeasurableSet s →
        (∀ g : G, g • s =ᵐ[μ] s) →
        (μ s = 0 ∨ μ s = 1) := by
  sorry
