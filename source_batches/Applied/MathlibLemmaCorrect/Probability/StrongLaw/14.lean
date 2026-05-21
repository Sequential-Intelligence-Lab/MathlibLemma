
-/

/-! #### Measure / probability / truncation / integrability -/
lemma ae_eq_of_truncation_eq_truncation {α} [MeasurableSpace α] {μ : Measure α}
    {f g : α → ℝ} (hf : Integrable f μ) (hg : Integrable g μ)
    (h : ∀ A > (0 : ℝ), truncation f A =ᵐ[μ] truncation g A) :
    f =ᵐ[μ] g := by
  sorry
