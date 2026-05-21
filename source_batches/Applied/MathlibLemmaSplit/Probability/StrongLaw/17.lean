
-/

/-! #### Measure / probability / truncation / integrability -/
lemma integrable_truncation_sup {α} [MeasurableSpace α] {μ : Measure α}
    (f : α → ℝ) (hf : Integrable f μ) (A B : ℝ) :
    Integrable (fun x => truncation f (max A B) x) μ := by
  sorry

/-! #### Probability / independence / identDistrib combinators -/
