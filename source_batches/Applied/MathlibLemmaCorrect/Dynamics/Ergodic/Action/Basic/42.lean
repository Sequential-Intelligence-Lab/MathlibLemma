import Mathlib

/-- If a bounded measurable function is invariant under an ergodic action, then
its essential supremum equals its essential infimum. -/
lemma ergodicSMul_essSup_eq_essInf_of_bdd_invariant
    {G α : Type*} [SMul G α] [MeasurableSpace α]
    (μ : Measure α) [ErgodicSMul G α μ]
    {f : α → ℝ} (hf_meas : Measurable f)
    (hf_bdd : ∃ C, ∀ᵐ x ∂μ, ‖f x‖ ≤ C)
    (hf_invar : ∀ g : G, f ∘ (fun x => g • x) =ᵐ[μ] f) :
    essSup (μ := μ) f = essInf (μ := μ) f := by
  sorry
