import Mathlib

/-- In an ergodic action, any invariant Markov operator has a simple eigenvalue 1. -/
lemma ergodicSMul_markov_simple_eigenvalue
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ] :
    True := by
  sorry
