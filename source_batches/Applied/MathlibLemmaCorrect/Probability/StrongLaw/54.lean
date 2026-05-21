
-/

/-! #### Measure / probability / truncation / integrability -/
lemma identDistrib_of_integrals_eq
    {α β} [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {ν : Measure β}
    {X : α → ℝ} {Y : β → ℝ}
    (h1 : ∀ s, MeasurableSet s → μ (X ⁻¹' s) = ν (Y ⁻¹' s)) :
    IdentDistrib X Y μ ν := by
  sorry
