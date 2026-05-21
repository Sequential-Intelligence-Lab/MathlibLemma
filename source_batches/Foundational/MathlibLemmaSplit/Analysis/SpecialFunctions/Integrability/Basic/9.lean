import Mathlib

lemma intervalIntegrable_rpow_sq {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : 0 ≤ r) :
    IntervalIntegrable (fun x : ℝ => (x ^ 2) ^ r) μ a b := by
  sorry
