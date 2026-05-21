import Mathlib

lemma eLpNorm_liminf_le {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : ℕ → α → E} :
    eLpNorm (fun x => liminf (fun n => f n x) atTop) p μ
      ≤ liminf (fun n => eLpNorm (f n) p μ) atTop := by
  sorry
