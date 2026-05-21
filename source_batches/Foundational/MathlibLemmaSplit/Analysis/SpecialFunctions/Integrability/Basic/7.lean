import Mathlib

lemma intervalIntegrable_rpow_abs {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : 0 ≤ r) :
    IntervalIntegrable (fun x : ℝ => |x| ^ r) μ a b := by
  sorry
