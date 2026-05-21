import Mathlib

/-- If a measure-preserving transformation is ergodic and commutes with a
group action that preserves the measure, then the group action is ergodic iff
the transformation is. -/
lemma ergodicSMul_iff_ergodic_of_commuting
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    {T : α → α} (hT_meas : Measurable T)
    (hT_pres : MeasurePreserving T μ μ)
    (hT_comm : ∀ g x, T (g • x) = g • T x)
    [SMulInvariantMeasure G α μ] :
    ErgodicSMul G α μ ↔ Ergodic T μ := by
  sorry
