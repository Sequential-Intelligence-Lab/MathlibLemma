import Mathlib

lemma eLpNorm_prod_le {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ContinuousENorm E] {μ : Measure α} {ν : Measure β}
    {p : ℝ≥0∞} {f : α × β → E} :
    eLpNorm f p (μ.prod ν)
      ≤ ∫⁻ a, eLpNorm (fun b => f (a, b)) p ν ∂μ := by
  sorry
