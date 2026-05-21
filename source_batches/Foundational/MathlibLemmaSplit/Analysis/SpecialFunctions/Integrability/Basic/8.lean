import Mathlib

lemma intervalIntegrable_rpow_mul_self {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : 0 ≤ r) :
    IntervalIntegrable (fun x : ℝ => (x * x) ^ r) μ a b := by
  sorry
