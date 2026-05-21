import Mathlib

/-- If `μ` is invariant under a group action and the action is ergodic, then
`μ` is an extremal point in the space of invariant probability measures. -/
lemma ergodicSMul_extremePoint_probability
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ]
    [ErgodicSMul G α μ] :
    IsExtremePoint {ν : Measure α | IsProbabilityMeasure ν ∧ SMulInvariantMeasure G α ν}
      μ := by
  sorry
