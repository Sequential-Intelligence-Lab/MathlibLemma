import Mathlib

/-- If an ergodic action preserves a probability measure and a function has
zero mean and is invariant, then it is almost surely zero. -/
lemma ergodicSMul_zero_mean_invariant_zero_ae
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_int : Integrable f μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f)
    (hf_mean_zero : ∫ x, f x ∂μ = 0) :
    f =ᵐ[μ] 0 := by
  sorry
