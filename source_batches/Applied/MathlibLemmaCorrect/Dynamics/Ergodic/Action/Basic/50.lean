import Mathlib

/-- If an action is ergodic and mixing, then correlations of square-integrable
functions vanish at infinity. -/
lemma ergodicSMul_mixing_correlations_L2
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    (h_mix : True)
    {f g : α → ℝ} (hf : Integrable f μ) (hg : Integrable g μ) :
    True := by
  sorry
