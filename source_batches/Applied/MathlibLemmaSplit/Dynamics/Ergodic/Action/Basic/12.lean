import Mathlib

/-- If an ergodic action preserves a probability measure, then every bounded
a.e.-invariant function has constant integral. -/
lemma integral_eq_const_of_ergodicSMul_invariant
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ]
    [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f)
    (hf_bdd : ∃ C, ∀ᵐ x ∂μ, ‖f x‖ ≤ C) :
    ∃ c : ℝ, f =ᵐ[μ] fun _ => c ∧ ∫ x, f x ∂μ = c := by
  sorry
