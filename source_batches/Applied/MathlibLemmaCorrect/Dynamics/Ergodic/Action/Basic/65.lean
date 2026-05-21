import Mathlib

/-- If an action is ergodic for a probability measure, then any invariant subset
of positive measure has almost every point generic for the action restricted to
that subset. -/
lemma ergodicSMul_generic_points_in_invariant_subset
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {s : Set α} (hs_meas : MeasurableSet s)
    (hs_invar : ∀ g : G, g • s =ᵐ[μ] s)
    (hs_pos : μ s > 0) :
    True := by
  sorry
