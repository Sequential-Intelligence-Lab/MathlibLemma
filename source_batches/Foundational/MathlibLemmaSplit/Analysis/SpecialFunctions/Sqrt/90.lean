import Mathlib

lemma sqrt_snorm_le {α E} [MeasureTheory.MeasurableSpace α]
    [NormedAddCommGroup E] [NormedSpace ℝ E]
    {μ : MeasureTheory.Measure α} {p : ℝ≥0∞} {f : α → ℝ}
    (hp : 0 < p) :
    ∥fun x => √(f x)∥_[p, μ] ≤ ∥f∥_[p, μ] := by
  sorry
