
-/

/-! #### Measure / probability / truncation / integrability -/
lemma integral_truncation_indicator_eq_integral_inter_Ioc
    {α} [MeasurableSpace α] {μ : Measure α} (f : α → ℝ) (A : ℝ) :
    ∫ x, truncation f A x ∂μ =
      ∫ x in {x | f x ∈ Set.Ioc (-A) A}, f x ∂μ := by
  sorry
