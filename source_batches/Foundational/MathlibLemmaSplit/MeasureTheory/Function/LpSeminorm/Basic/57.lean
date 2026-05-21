import Mathlib

lemma eLpNorm_limSup_le {α E} [MeasurableSpace α] [ContinuousENorm E]
    {μ : Measure α} {p : ℝ≥0∞} {f : ℕ → α → E} :
    eLpNorm (fun x => limsup (fun n => f n x) atTop) p μ
      ≤ limsup (fun n => eLpNorm (f n) p μ) atTop := by
  sorry
