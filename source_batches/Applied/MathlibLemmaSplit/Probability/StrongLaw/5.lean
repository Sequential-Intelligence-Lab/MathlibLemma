
-/

/-! #### Measure / probability / truncation / integrability -/
lemma integral_truncation_tendsto_integral_atTop_nonneg {α} [MeasurableSpace α]
    {μ : Measure α} (f : α → ℝ)
    (h_int : Integrable f μ) (h_nonneg : 0 ≤ f) :
    Tendsto (fun A : ℝ => ∫ x, truncation f A x ∂μ) atTop (𝓝 (∫ x, f x ∂μ)) := by
  sorry
