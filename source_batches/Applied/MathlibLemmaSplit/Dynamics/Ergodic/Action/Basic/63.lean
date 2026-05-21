import Mathlib

/-- If the action is ergodic for a probability measure and T is a measure-preserving
transformation commuting with the action, then T is ergodic as well. -/
lemma ergodic_of_measurePreserving_commuting_with_ergodicSMul
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {T : α → α} (hT_meas : Measurable T)
    (hT_pres : MeasurePreserving T μ μ)
    (hT_comm : ∀ g x, T (g • x) = g • T x) :
    Ergodic T μ := by
  sorry
