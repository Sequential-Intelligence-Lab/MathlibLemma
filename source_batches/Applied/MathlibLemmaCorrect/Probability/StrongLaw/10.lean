
-/

/-! #### Measure / probability / truncation / integrability -/
lemma truncation_Lp_stronglyMeasurable {α} [MeasurableSpace α] {μ : Measure α}
    {f : α → ℝ} {A : ℝ} (hf : MemLp f p μ) :
    AEStronglyMeasurable (truncation f A) μ := by
  sorry
