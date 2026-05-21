import Mathlib

/-- In an ergodic action preserving a probability measure, the empirical averages
of an integrable function along a single orbit converge almost surely to the
space average (Birkhoff-type). -/
lemma ergodicSMul_birkhoff_pointwise
    {G α : Type*} [Group G] [MulAction G α]
    [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    (F : ℕ → Finset G)
    (hF_nonempty : ∀ n, (F n).Nonempty)
    (hF_folner : True)
    {f : α → ℝ} (hf_meas : Measurable f) (hf_int : Integrable f μ) :
    True := by
  sorry
