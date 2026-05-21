import Mathlib


variable {α β γ δ : Type*}

open scoped ENNReal BigOperators
open Set Filter MeasureTheory

variable [MeasurableSpace α] [MeasurableSpace β] [MeasurableSpace γ]

/-! ### Brainstormed lemmas about `dirac` and basic measure theory -/
lemma Measure.dirac_apply_closedBall
    [PseudoMetricSpace α] [MeasurableSingletonClass α]
    (a x : α) (r : ℝ) :
    Measure.dirac x (Metric.closedBall a r) =
      if dist x a ≤ r then 1 else 0 := by
  classical
  by_cases h : dist x a ≤ r
  · -- Case: x is in the closed ball
    have hx : x ∈ Metric.closedBall a r :=
      Metric.mem_closedBall.mpr h
    simp [Metric.mem_closedBall, h, hx]
  · -- Case: x is not in the closed ball
    have hx : x ∉ Metric.closedBall a r := by
      intro hx'
      exact h (Metric.mem_closedBall.mp hx')
    simp [Metric.mem_closedBall, h, hx]
