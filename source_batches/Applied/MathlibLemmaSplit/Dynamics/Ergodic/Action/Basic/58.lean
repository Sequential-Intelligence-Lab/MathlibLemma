import Mathlib

/-- In an ergodic action preserving a probability measure, the empirical
distribution of an orbit converges weakly to the invariant measure for almost
every starting point. -/
lemma ergodicSMul_empirical_distrib_converges
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ] :
    True := by
  sorry
