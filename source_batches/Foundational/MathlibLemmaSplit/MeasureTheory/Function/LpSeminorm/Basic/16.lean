import Mathlib

lemma eLpNorm'_sum_finite {ι α E} [Fintype ι] [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} {f : ι → α → E} {q : ℝ} :
    eLpNorm' (fun x => ∑ i, f i x) q μ
      ≤ ∑ i, eLpNorm' (f i) q μ := by
  sorry
