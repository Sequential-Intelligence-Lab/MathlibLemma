import Mathlib

/-- In an ergodic action preserving a probability measure, the integral of a
G-invariant integrable function is equal to its essential infimum and essential supremum. -/
lemma integral_eq_essInf_eq_essSup_of_ergodicSMul
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [IsProbabilityMeasure μ]
    [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_int : Integrable f μ)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    ∫ x, f x ∂μ = essInf (μ := μ) f ∧
    ∫ x, f x ∂μ = essSup (μ := μ) f := by
  sorry
