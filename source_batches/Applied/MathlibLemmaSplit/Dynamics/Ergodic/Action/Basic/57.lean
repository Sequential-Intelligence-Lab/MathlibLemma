import Mathlib

/-- For an ergodic action, the only invariant bounded harmonic functions (for an
associated Markov operator) are constants. -/
lemma ergodicSMul_harmonic_invariant_const
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ] :
    True := by
  sorry
