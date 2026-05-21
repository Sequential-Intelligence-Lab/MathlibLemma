import Mathlib

lemma eLpNorm_pos_iff_ne_zero {α E} [MeasurableSpace α] [ENormedAddMonoid E]
    {μ : Measure α} {p : ℝ≥0∞} (hp : p ≠ 0) {f : α → E} :
    0 < eLpNorm f p μ ↔ f ≠ (fun _ => 0) := by
  sorry
