import Mathlib

/-- If the action is ergodic for a probability measure, then any invariant
integrable function has zero variance. -/
lemma ergodicSMul_var_eq_zero_of_invariant
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f) (hf_int : Integrable f μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∫ x, (f x - ∫ y, f y ∂μ)^2 ∂μ = 0 := by
  sorry
