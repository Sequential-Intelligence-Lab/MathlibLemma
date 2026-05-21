import Mathlib

/-- If an ergodic action preserves a probability measure and a function is
centered and invariant, then all its moments vanish. -/
lemma ergodicSMul_invariant_centered_moments_zero
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_int : ∀ n : ℕ, Integrable (fun x => (f x) ^ n) μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f)
    (hf_mean_zero : ∫ x, f x ∂μ = 0) :
    ∀ n : ℕ, ∫ x, (f x) ^ n ∂μ = 0 := by
  sorry
