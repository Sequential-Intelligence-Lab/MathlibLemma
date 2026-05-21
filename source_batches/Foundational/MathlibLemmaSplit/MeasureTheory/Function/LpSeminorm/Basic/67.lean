import Mathlib

lemma eLpNorm_swap {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ContinuousENorm E] {μ : Measure (α × β)} {p : ℝ≥0∞}
    {f : α × β → E} :
    eLpNorm (fun p : β × α => f (p.2, p.1)) p (Measure.map Prod.swap μ)
      = eLpNorm f p μ := by
  sorry
