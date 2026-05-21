import Mathlib

lemma intervalIntegrable_abs_rpow {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (h : -1 < r) :
    IntervalIntegrable (fun x => |x| ^ r) volume a b := by
  sorry
