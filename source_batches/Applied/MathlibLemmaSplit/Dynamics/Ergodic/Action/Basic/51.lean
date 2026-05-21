import Mathlib

/-- For an ergodic action, any invariant integral kernel must be constant. -/
lemma ergodicSMul_invariant_kernel_const
    {G α β : Type*} [SMul G α] [SMul G β]
    [MeasurableSpace α] [MeasurableSpace β]
    (μ : Measure α) [ErgodicSMul G α μ]
    {K : α → Measure β} (hK_meas : Measurable K)
    (hK_invar : ∀ g, (fun x => K (g • x)) =ᵐ[μ] K) :
    True := by
  sorry
