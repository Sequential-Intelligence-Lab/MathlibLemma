import Mathlib

lemma intervalIntegrable_rpow_nonneg {μ : Measure ℝ} [IsLocallyFiniteMeasure μ]
    {a b r : ℝ} (hr : 0 ≤ r) :
    IntervalIntegrable (fun x => x ^ r) μ a b := by
  sorry
