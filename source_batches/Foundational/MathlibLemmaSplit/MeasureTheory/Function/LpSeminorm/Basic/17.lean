import Mathlib

lemma eLpNorm_sum_finite {ι α E} [Fintype ι] [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {f : ι → α → E} {p : ℝ≥0∞} :
    eLpNorm (fun x => ∑ i, f i x) p μ
      ≤ ∑ i, eLpNorm (f i) p μ := by
  sorry
