
-/

/-! #### Measure / probability / truncation / integrability -/
lemma IndepFun.comp_right {α β γ} [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {μ : Measure α} {X Y : α → β} {φ : β → γ}
    (hXY : IndepFun X Y μ) (hφ : Measurable φ) :
    IndepFun X (φ ∘ Y) μ := by
  sorry
