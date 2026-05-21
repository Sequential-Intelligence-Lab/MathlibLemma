import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_apply_ball
    [PseudoMetricSpace α] [MeasurableSingletonClass α]
    (a x : α) {r : ℝ} (hr : 0 < r) :
    Measure.dirac x (Metric.ball a r) =
      if dist x a < r then 1 else 0 := by
  sorry
