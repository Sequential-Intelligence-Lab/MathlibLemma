
-/

/-! #### Measure / probability / truncation / integrability -/
lemma truncation_bound_integral_sq {α} [MeasurableSpace α] {μ : Measure α}
    (f : α → ℝ) (hf : AEStronglyMeasurable f μ) (A : ℝ) :
    ∫ x, (truncation f A x)^2 ∂μ ≤ A^2 * μ Set.univ := by
  sorry
