import Mathlib

/-- If `μ` is an extremal invariant probability measure, and the action is
jointly measurable, then it is ergodic. -/
lemma ergodicSMul_of_extremePoint_probability
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ]
    [SMulInvariantMeasure G α μ]
    (h_ext : IsExtremePoint {ν : Measure α | IsProbabilityMeasure ν ∧
        SMulInvariantMeasure G α ν} μ)
    (hmeas : ∀ g : G, Measurable fun x : α => g • x) :
    ErgodicSMul G α μ := by
  sorry
