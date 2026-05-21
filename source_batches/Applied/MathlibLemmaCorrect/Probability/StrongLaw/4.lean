
-/

/-! #### Measure / probability / truncation / integrability -/
lemma integral_truncation_monotone_in_A {α} [MeasurableSpace α] {μ : Measure α}
    (f : α → ℝ) (hf : 0 ≤ f) :
    Monotone fun A : ℝ => ∫ x, truncation f A x ∂μ := by
  sorry
