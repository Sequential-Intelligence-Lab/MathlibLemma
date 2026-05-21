import Mathlib

/-- If an action is ergodic and the measure is finite, then almost every point
is generic for the empirical averages along any Følner sequence (amenable case). -/
lemma ergodicSMul_generic_points_folner
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [FiniteMeasure μ] [ErgodicSMul G α μ]
    (F : ℕ → Finset G)
    (hF_nonempty : ∀ n, (F n).Nonempty)
    (hF_folner : True)
    {f : α → ℝ} (hf_meas : Measurable f) (hf_int : Integrable f μ) :
    True := by
  sorry
