import Mathlib

/-- For an ergodic action on a probability space, the action is mixing at least
along a subsequence if a weak mixing condition holds. (informal statement). -/
lemma ergodicSMul_mixing_subseq_of_weakMixing
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    (h_weak : ∀ s t, MeasurableSet s → MeasurableSet t →
      (∃ subseq : ℕ → G, Tendsto (fun n => μ ((subseq n) • s ∩ t)) atTop
        (𝓝 (μ s * μ t)))) :
    True := by
  -- placeholder lemma capturing an advanced mixing concept
  sorry
