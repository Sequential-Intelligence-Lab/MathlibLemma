
-/

/-! #### Measure / probability / truncation / integrability -/
lemma identDistrib_truncation_pow {α β} [MeasurableSpace α] [MeasurableSpace β]
    {μ : Measure α} {ν : Measure β} (f : α → ℝ) (g : β → ℝ) (A : ℝ) (k : ℕ)
    (h : IdentDistrib f g μ ν) :
    IdentDistrib (fun x => (truncation f A x)^k) (fun y => (truncation g A y)^k) μ ν := by
  sorry
