
-/

/-! #### Measure / probability / truncation / integrability -/
lemma IdentDistrib.comp_ae_eq {α β γ} [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]
    {μ : Measure α} {ν : Measure β} {f : α → γ} {g : β → γ}
    (h : IdentDistrib f g μ ν) {φ : γ → ℝ} (hφ : Measurable φ) :
    IdentDistrib (φ ∘ f) (φ ∘ g) μ ν := by
  simpa using h.comp hφ
