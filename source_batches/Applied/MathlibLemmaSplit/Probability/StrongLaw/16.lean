
-/

/-! #### Measure / probability / truncation / integrability -/
lemma tendsto_integral_truncation_norm
    {α} [MeasurableSpace α] {μ : Measure α} (f : α → ℝ)
    (hf : Integrable f μ) :
    Tendsto (fun A : ℝ => ∫ x, ‖truncation f A x‖ ∂μ) atTop (𝓝 (∫ x, ‖f x‖ ∂μ)) := by
  sorry
