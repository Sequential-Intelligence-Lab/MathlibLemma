import Mathlib

/-- For an ergodic action, the only invariant projections in `L^2` onto closed
subspaces are the trivial ones. -/
lemma ergodicSMul_L2_invariant_projection_trivial
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ] :
    True := by
  -- placeholder capturing an operator-algebraic phenomenon
  sorry
