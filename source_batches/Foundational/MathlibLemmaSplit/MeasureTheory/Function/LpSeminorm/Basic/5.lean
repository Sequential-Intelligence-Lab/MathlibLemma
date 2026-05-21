import Mathlib

lemma eLpNorm'_map_mul {α β E} [MeasurableSpace α] [MeasurableSpace β]
    [ENormedAddMonoid E] {μ : Measure α} {f : β → E} {g : α → β} {q : ℝ}
    (hg : AEMeasurable g μ) :
    eLpNorm' (f ∘ g) q μ ≤ eLpNorm' f q (Measure.map g μ) := by
  sorry
