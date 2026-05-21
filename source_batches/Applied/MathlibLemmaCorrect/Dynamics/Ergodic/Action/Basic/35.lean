import Mathlib

/-- If an ergodic action preserves a probability measure, then every invariant
L²-function is almost surely constant. -/
lemma ergodicSMul_L2_invariant_const
    {G α : Type*} [SMul G α] [MeasurableSpace α] (μ : Measure α)
    [IsProbabilityMeasure μ] [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_sq_int : Integrable (fun x => (f x)^2) μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∃ c, f =ᵐ[μ] fun _ => c := by
  sorry
