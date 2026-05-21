import Mathlib

/-- In an ergodic action on a probability space, if a function is invariant and
nonnegative, its integral is either zero or positive and its support is conull. -/
lemma ergodicSMul_nonneg_invariant_integral_pos_iff_conull_support
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_nonneg : ∀ᵐ x ∂μ, 0 ≤ f x)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    (∫ x, f x ∂μ = 0 ∨ μ {x | f x ≠ 0}ᶜ = 0) := by
  sorry
