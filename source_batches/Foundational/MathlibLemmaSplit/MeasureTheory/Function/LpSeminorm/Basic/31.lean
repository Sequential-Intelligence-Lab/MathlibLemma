import Mathlib

lemma eLpNorm_sub_self {α E} [MeasurableSpace α] [NormedAddCommGroup E]
    {μ : Measure α} {p : ℝ≥0∞} {f : α → E} :
    eLpNorm (fun x => f x - f x) p μ = 0 := by
  sorry
