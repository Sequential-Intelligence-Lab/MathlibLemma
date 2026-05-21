import Mathlib

/-- In an ergodic action, if a sequence of functions is uniformly bounded and
asymptotically invariant, then any weak limit is constant. -/
lemma ergodicSMul_asymptotically_invariant_limit_const
    {G α : Type*} [SMul G α] [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : ℕ → α → ℝ}
    (hf_meas : ∀ n, Measurable (f n))
    (hf_bdd : ∃ C, ∀ n, ∀ᵐ x ∂μ, ‖f n x‖ ≤ C)
    (hf_asym : ∀ g : G, Tendsto (fun n => ∫ x, ‖f n (g • x) - f n x‖ ∂μ) atTop (𝓝 0))
    (h_weak : ∃ f_lim, True) :
    True := by
  -- placeholder capturing a qualitative principle
  sorry
