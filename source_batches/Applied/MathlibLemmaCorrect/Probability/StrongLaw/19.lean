
-/

/-! #### Measure / probability / truncation / integrability -/
lemma IdentDistrib.integral_sq {α β} [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {ν : Measure β} {f : α → ℝ} {g : β → ℝ}
    (h : IdentDistrib f g μ ν)
    (hf : Integrable (fun x => (f x)^2) μ) :
    ∫ x, (f x)^2 ∂μ = ∫ y, (g y)^2 ∂ν := by
  sorry
